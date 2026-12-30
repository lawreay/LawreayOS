# Tiny Core 16.2 release-runtime source records

These SHA-256 values identify the two files extracted directly from the verified
`TinyCorePure64-16.2.iso` core archive during the 2026-12-30 verification run.

They are release-runtime references, not replacements for the separately
vendored Core-scripts Git snapshot. The CI verifier re-extracts the files from
the pinned ISO, checks these hashes, and publishes the exact release copies and
unified diffs as a workflow artifact.

| Path | SHA-256 |
|---|---|
| `etc/init.d/tc-functions` | `41a9480329072b746ca412c513d2170511b6c744c95797e01f497fd510c53503` |
| `usr/bin/tce-update` | `c37a8d68a99f1abf6e1bca8b07c2eb31203b2139f42924ca42020935d4903dfe` |

The pinned Git snapshot remains unchanged. Do not copy these release files over
the upstream snapshot or use them as a patch without a separate review.
