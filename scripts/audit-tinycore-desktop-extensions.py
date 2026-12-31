#!/usr/bin/env python3
"""Audit Tiny Core extension metadata without installing or modifying the system."""

from __future__ import annotations

import argparse
import json
import re
import sys
from dataclasses import asdict, dataclass
from html.parser import HTMLParser
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

DEFAULT_REPOSITORY = "https://distro.ibiblio.org/tinycorelinux/16.x/x86_64/tcz/"
DEFAULT_EXTENSIONS = (
    "jwm.tcz", "pcmanfm.tcz", "xfe.tcz", "rox-filer.tcz",
    "emelfm2.tcz", "emelfm3.tcz", "nautilus.tcz", "htop.tcz",
    "gnome-system-monitor.tcz", "openbox.tcz",
    "firefox-ESR.tcz", "leafpad.tcz", "xpopple-xpdf.tcz",
    "xarchiver.tcz", "gpicview.tcz", "mtpaint.tcz",
    "mpv.tcz", "audacious.tcz", "scrot.tcz", "galculator.tcz",
)
EXTENSION_PATTERN = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._+-]*\.tcz$")


class IndexParser(HTMLParser):
    """Collect exact filenames from an Apache-style directory index."""

    def __init__(self):
        super().__init__()
        self.files = set()

    def handle_starttag(self, tag, attrs):
        if tag.lower() != "a":
            return
        href = dict(attrs).get("href")
        if href and "/" not in href and not href.startswith(("?", "#")):
            self.files.add(href)


@dataclass
class ExtensionAudit:
    extension: str
    available: bool
    reported_size: str | None
    version: str | None
    licence: str | None
    direct_dependencies: list[str]
    dependency_tree_entries: list[str]
    package_files: list[str]
    missing_dependencies: list[str]
    metadata: dict[str, bool]
    errors: list[str]


def parse_info(content):
    fields = {}
    for line in content.splitlines():
        if ":" not in line:
            continue
        key, value = line.split(":", 1)
        fields[key.strip().lower()] = value.strip()
    return fields.get("version"), fields.get("copying-policy"), fields.get("size")


def parse_dependencies(content):
    dependencies = []
    for line in content.splitlines():
        value = line.strip()
        if not value or value.startswith("#"):
            continue
        if not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._+-]*\.tcz", value):
            raise ValueError(f"Unexpected dependency entry: {value}")
        if value not in dependencies:
            dependencies.append(value)
    return dependencies


def parse_file_list(content):
    return list(dict.fromkeys(line.strip().lstrip("./") for line in content.splitlines() if line.strip()))


def parse_tree(content, root_extension):
    found = []
    for line in content.splitlines():
        for candidate in re.findall(r"[A-Za-z0-9][A-Za-z0-9._+-]*\.tcz", line):
            if candidate != root_extension and candidate not in found:
                found.append(candidate)
    return found


def fetch_text(url):
    request = Request(url, headers={"User-Agent": "LawreayOS-extension-audit/1.0"})
    with urlopen(request, timeout=20) as response:
        return response.read().decode("utf-8", errors="replace")


def audit_extension(repository, extension, index_files):
    base = repository.rstrip("/") + "/"
    available = extension in index_files
    errors = []
    metadata = {}
    version = licence = reported_size = None
    direct_dependencies = []
    dependency_tree_entries = []
    package_files = []

    if not available:
        return ExtensionAudit(
            extension, False, None, None, None, [], [], [], [],
            {}, ["Extension is not listed in the selected repository index."],
        )

    for suffix in (".info", ".dep", ".tree", ".list", ".md5.txt"):
        name = extension + suffix
        try:
            body = fetch_text(base + name)
            metadata[suffix] = True
            if suffix == ".info":
                version, licence, reported_size = parse_info(body)
            elif suffix == ".dep":
                direct_dependencies = parse_dependencies(body)
            elif suffix == ".tree":
                dependency_tree_entries = parse_tree(body, extension)
            elif suffix == ".list":
                package_files = parse_file_list(body)
            elif suffix == ".md5.txt" and not re.search(r"\b[0-9a-fA-F]{32}\b", body):
                errors.append("Checksum metadata exists but contains no recognizable MD5 digest.")
        except (HTTPError, URLError, TimeoutError, UnicodeError, ValueError) as exc:
            metadata[suffix] = False
            errors.append(f"{name}: {exc}")

    dependencies = list(dict.fromkeys(direct_dependencies + dependency_tree_entries))
    missing_dependencies = [name for name in dependencies if name not in index_files]
    if missing_dependencies:
        errors.append("Dependencies missing from repository index: " + ", ".join(missing_dependencies))

    return ExtensionAudit(
        extension=extension,
        available=True,
        reported_size=reported_size,
        version=version,
        licence=licence,
        direct_dependencies=direct_dependencies,
        dependency_tree_entries=dependency_tree_entries,
        package_files=package_files,
        missing_dependencies=missing_dependencies,
        metadata=metadata,
        errors=errors,
    )


def main():
    parser = argparse.ArgumentParser(
        description="Read Tiny Core extension metadata; this tool does not install packages."
    )
    parser.add_argument("--repository", default=DEFAULT_REPOSITORY)
    parser.add_argument("--extensions", nargs="+", default=list(DEFAULT_EXTENSIONS))
    parser.add_argument("--output", help="Optional JSON report path.")
    args = parser.parse_args()

    invalid = [name for name in args.extensions if not EXTENSION_PATTERN.fullmatch(name)]
    if invalid:
        parser.error("Invalid extension filename(s): " + ", ".join(invalid))

    index_url = args.repository.rstrip("/") + "/"
    try:
        index_html = fetch_text(index_url)
    except (HTTPError, URLError, TimeoutError) as exc:
        print(f"Unable to read extension index: {exc}", file=sys.stderr)
        return 2

    index_parser = IndexParser()
    index_parser.feed(index_html)
    results = [
        audit_extension(args.repository, extension, index_parser.files)
        for extension in args.extensions
    ]
    report = {
        "repository": index_url,
        "architecture": "x86_64",
        "mode": "read-only metadata audit; no packages downloaded or installed",
        "extensions": [asdict(result) for result in results],
    }
    rendered = json.dumps(report, indent=2, sort_keys=True)
    if args.output:
        with open(args.output, "w", encoding="utf-8") as output:
            output.write(rendered + "\n")
    print(rendered)

    missing = [result.extension for result in results if not result.available]
    incomplete = [result.extension for result in results if result.errors]
    return 1 if missing or incomplete else 0


if __name__ == "__main__":
    raise SystemExit(main())
