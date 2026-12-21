#!/bin/sh
# The sandbox's quality check (context adp-quality/sandbox-tests), run by scripts/governance_sandbox_check.py on a clean checkout of the head.
# It checks something real about the tree, so that a red head is possible: every file is UTF-8 text, CODEOWNERS names only human owners.
set -eu
test -f .github/CODEOWNERS
! grep -Eiq '\[bot\]|adp-(dev-agent|write|quality)' .github/CODEOWNERS
for f in $(git ls-files); do iconv -f UTF-8 -t UTF-8 "$f" >/dev/null; done
echo "sandbox check passed"
