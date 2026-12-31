import importlib.util
import pathlib
import sys
import unittest

SCRIPT = pathlib.Path(__file__).resolve().parents[1] / "scripts" / "audit-tinycore-desktop-extensions.py"
SPEC = importlib.util.spec_from_file_location("desktop_audit", SCRIPT)
AUDIT = importlib.util.module_from_spec(SPEC)
sys.modules[SPEC.name] = AUDIT
SPEC.loader.exec_module(AUDIT)


class DesktopExtensionAuditTests(unittest.TestCase):
    def test_index_parser_collects_only_file_names(self):
        parser = AUDIT.IndexParser()
        parser.feed('<a href="jwm.tcz">jwm.tcz</a><a href="src/">src/</a><a href="../">parent</a>')
        self.assertEqual(parser.files, {"jwm.tcz"})

    def test_info_parser_extracts_version_licence_and_size(self):
        result = AUDIT.parse_info(
            "Title: JWM\nVersion: 2.4.5\nCopying-policy: GPL-2.0\nSize: 100K\n"
        )
        self.assertEqual(result, ("2.4.5", "GPL-2.0", "100K"))

    def test_dependency_parser_ignores_blank_and_comment_lines(self):
        self.assertEqual(
            AUDIT.parse_dependencies("\n# comment\nXlibs.tcz\nglib2.tcz\n"),
            ["Xlibs.tcz", "glib2.tcz"],
        )

    def test_dependency_parser_rejects_foreign_package_paths(self):
        with self.assertRaises(ValueError):
            AUDIT.parse_dependencies("../foreign-package.deb")

    def test_file_list_parser_normalizes_and_deduplicates_paths(self):
        self.assertEqual(
            AUDIT.parse_file_list("./usr/local/bin/jwm\nusr/local/bin/jwm\nusr/local/bin/jwm_initmenu\n"),
            ["usr/local/bin/jwm", "usr/local/bin/jwm_initmenu"],
        )

    def test_tree_parser_deduplicates_and_excludes_root(self):
        self.assertEqual(
            AUDIT.parse_tree("jwm.tcz\nXlibs.tcz\nglib2.tcz\nXlibs.tcz\n", "jwm.tcz"),
            ["Xlibs.tcz", "glib2.tcz"],
        )

    def test_audit_marks_missing_transitive_dependencies(self):
        original = AUDIT.fetch_text
        try:
            AUDIT.fetch_text = lambda url: {
                ".info": "Version: 1.0\nCopying-policy: GPL\nSize: 10K\n",
                ".dep": "Xlibs.tcz\n",
                ".tree": "jwm.tcz\nXlibs.tcz\nmissing-lib.tcz\n",
                ".list": "usr/local/bin/jwm\n",
                ".md5.txt": "0123456789abcdef0123456789abcdef  jwm.tcz\n",
            }[next(s for s in (".info", ".dep", ".tree", ".list", ".md5.txt") if url.endswith("jwm.tcz" + s))]
            result = AUDIT.audit_extension("https://example.invalid/tcz", "jwm.tcz", {"jwm.tcz", "Xlibs.tcz"})
            self.assertEqual(result.missing_dependencies, ["missing-lib.tcz"])
            self.assertTrue(result.errors)
        finally:
            AUDIT.fetch_text = original


if __name__ == "__main__":
    unittest.main()
