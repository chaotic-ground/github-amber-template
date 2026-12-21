#!/bin/sh
# Writes the entry file's public functions, from `amber docs`, between README.md's api markers.
set -eu
cd "$(dirname "$0")/.."

# The entry file is the one .ab file at the top of the repository.
set -- *.ab
if [ "$#" -ne 1 ] || [ ! -f "$1" ]; then
    echo "expected one .ab file at the top of the repository, found: $*" >&2
    exit 1
fi

api=$(mktemp)
trap 'rm -f "$api" "$api.readme"' EXIT

# amber docs lists private functions too, so keep the sections whose signature starts with pub.
amber docs "$1" - | awk '
    function flush() { if (keep) printf "%s", section; section = ""; keep = 0 }
    /^## / { flush(); sub(/^## /, "### ") }
    signature { keep = /^pub fun /; signature = 0 }
    /^```ab$/ { signature = 1 }
    { sub(/[ \t]+$/, ""); section = section $0 "\n" }
    END { flush() }
' | awk 'NF { for (; blank > 0; blank--) print ""; print; next } { blank++ }' > "$api"

awk -v api="$api" '
    /^<!-- api end -->$/ { skip = 0 }
    !skip { print }
    /^<!-- api start -->$/ {
        print ""
        while ((getline line < api) > 0) print line
        print ""
        skip = 1
    }
' README.md > "$api.readme"
mv "$api.readme" README.md
