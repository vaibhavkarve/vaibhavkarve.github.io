#!/bin/sh
# Validate the generated HTML with the Nu Html Checker (the W3C validator).
set -eu
cd "$(dirname "$0")"

# Not checked: the Lean docs and the notebook export python_sqlite.html, which
# other tools generated, and pandoc/template.html, which is not a full page.
# The filtered message warns that a sandbox with both of these values protects
# nothing. That holds only for frames from this website; the one frame that uses
# them, the Illinois video, comes from another.
git ls-files -z '*.html' ':!igl2020-docs' ':!md' ':!pandoc' ':!python_sqlite.html' |
    xargs -0 java -jar node_modules/vnu-jar/build/dist/vnu.jar --errors-only \
        --filterpattern '(?s).*allow-same-origin allow-scripts.*'
