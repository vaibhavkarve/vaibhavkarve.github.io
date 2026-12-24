#!/bin/sh
# Build the website: convert md/**/*.md to HTML and copy everything else in md/
# (PDFs, images, CSS) to the same path in _site/, which is deleted first.
#
# The only requirement is Pandoc 3.5 or newer: https://pandoc.org/installing.html
set -eu
cd "$(dirname "$0")"
site=_site

# Older versions, including the ones in some Linux distributions, number the
# first section 0.1 instead of 1.
pandoc lua -e 'os.exit(pandoc.types.Version(PANDOC_VERSION) >= "3.5")' || {
    echo "build.sh needs Pandoc 3.5 or newer: https://pandoc.org/installing.html" >&2
    exit 1
}

rm -rf "$site"

# Print the value of a key from a page's YAML header.
header() { sed -n "2,/^---\$/s/^$1: *//p" "$2"; }

# Print the public address of a page, without a final index.html.
address() {
    case $1 in
        index.html | */index.html) echo "https://vaibhavkarve.github.io/${1%index.html}" ;;
        *) echo "https://vaibhavkarve.github.io/$1" ;;
    esac
}

# render PATH < MARKDOWN: write PATH in the site, using the page options in $@.
render() {
    out=$1; shift
    mkdir -p "$(dirname "$site/$out")"
    # "../" once for each directory level, so that pages in subfolders find the CSS.
    root=$(dirname "$out" | sed 's|[^/.][^/]*|..|g; s|^\.$||; s|\(.\)$|\1/|')
    # GitHub Pages shows 404.html for a missing page at any depth.
    [ "$out" != 404.html ] || root=/
    # The missing-page notice has no address of its own.
    [ "$out" = 404.html ] || set -- "$@" --variable url="$(address "$out")"
    pandoc --defaults pandoc/defaults.yaml --variable root="$root" --output "$site/$out" "$@"
}

(cd md && find . -type f ! -name '*.md' ! -name '*~' ! -name '.*' | sed 's|^\./||') |
while IFS= read -r file; do
    mkdir -p "$(dirname "$site/$file")"
    cp "md/$file" "$site/$file"
done

pages=$(cd md && find . -type f -name '*.md' ! -name '.*' | sed 's|^\./||' | LC_ALL=C sort)
for page in $pages; do
    set --
    toc=$(header toc-depth "md/$page")
    # Sections start at <h2>, so "toc-depth: 1" in a page means <h2> only.
    [ -z "$toc" ] || set -- "$@" --toc --toc-depth=$((toc + 1))
    [ "$(header number-sections "md/$page")" = false ] || set -- "$@" --number-sections
    [ "$(header home-link "md/$page")" = false ] || set -- "$@" --variable home=true
    echo "$page"
    render "${page%.md}.html" "$@" "md/$page"
done

echo "sitemap"
# shellcheck disable=SC2046 # page names contain no spaces
(cd md && pandoc lua ../pandoc/sitemap.lua $(echo "$pages" | grep -vx 404.md)) | render sitemap.html --variable home=true

# The same list for search engines. See https://www.sitemaps.org/protocol.html
{
    echo '<?xml version="1.0" encoding="UTF-8"?>'
    echo '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">'
    for page in $pages; do
        [ "$page" = 404.md ] || echo "  <url><loc>$(address "${page%.md}.html")</loc></url>"
    done
    echo '</urlset>'
} > "$site/sitemap.xml"
