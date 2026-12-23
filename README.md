# vaibhavskarve.github.io

A website that will host my CV and info to latest projects.

The website can be accessed at: [vaibhavkarve.github.io](https://vaibhavkarve.github.io "vaibhavkarve.github.io").

## Editing the website

The pages are written in [Pandoc Markdown](https://pandoc.org/MANUAL.html#pandocs-markdown)
and live in `md/`. The HTML files at the top of the repository are generated, so do not edit them by hand.

1. Install [Pandoc](https://pandoc.org/installing.html) (version 3.5 or newer; the one packaged by your Linux distribution may be too old) and, optionally,
   [just](https://just.systems/).
2. Edit or add a `.md` file in `md/`.
3. Run `just htmls` (or `./build.sh`), then commit both the Markdown and the HTML.
   `just serve` builds the website and previews it at <http://localhost:8000>.

Write math as `$x$` or `$$x$$`. Images, PDFs and CSS also go in `md/`, and the build copies them into place.
The sitemap is generated from the page titles.

Each page starts with a header:

```yaml
---
title: "Page title"
subtitle: "Optional line under the title"
description: "One sentence for search results and link previews"
toc-depth: 2           # levels in the table of contents; leave out for no table
number-sections: false # leave out to number the sections
home-link: false       # leave out to show the Home link
emphasis-lang: de      # the language of *emphasized* words, if it is not English
---
```

Page layout is in `pandoc/template.html` and Pandoc's options are in `pandoc/defaults.yaml`.

## Checks

GitHub Actions runs these on every pull request and on every push to `master`:

- **Lint:** the build script, the justfile, the workflows, the Markdown, the CSS and the generated HTML.
- **Build:** `build.sh` must produce exactly the HTML that is committed. If this fails, run `just htmls` and commit the result.
- **Links:** every link between the site's own pages, files and sections must work.

When all three pass on `master`, the same workflow publishes the site, provided the Pages source in the repository settings is "GitHub Actions".
With the source set to a branch, GitHub publishes the committed files instead.

Links to other websites are checked once a week, because they can break without any change here.

To run the Markdown, CSS and HTML checks on your computer, install [Node.js](https://nodejs.org/) and Java, then run `npm ci` and `npm run lint`.
To check the links, install [lychee](https://lychee.cli.rs/) and run `lychee --offline --include-fragments --root-dir "$PWD" .`
