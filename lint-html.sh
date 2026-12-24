#!/bin/sh
# Validate the HTML that build.sh wrote to _site/ with the Nu Html Checker (the W3C validator).
set -eu
cd "$(dirname "$0")"

# The filtered message warns that a sandbox with both of these values protects
# nothing. That holds only for frames from this website; the one frame that uses
# them, the Illinois video, comes from another.
#
# Google's ownership file is one line of text, not a page, and must stay as it is.
find _site -name '*.html' ! -path '_site/google*.html' -print0 |
    xargs -0 java -jar node_modules/vnu-jar/build/dist/vnu.jar --errors-only \
        --filterpattern '(?s).*allow-same-origin allow-scripts.*'
