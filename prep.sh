#!/bin/sh
# Temporary: adds Evergreen Common Lisp (EGCL) support to trivial-gray-streams
# until the upstream pull request below is merged.  Upstream source is
# unchanged: https://github.com/trivial-gray-streams/trivial-gray-streams
#   PR: https://github.com/trivial-gray-streams/trivial-gray-streams/pull/20
set -eu
patch=/github/workspace/egcl.patch
if patch -p1 -R --dry-run -s -f < "$patch" >/dev/null 2>&1; then
    echo "egcl.patch is already in upstream; remove it and prep.sh from this repo."
    exit 0
fi
patch -p1 --forward < "$patch"
