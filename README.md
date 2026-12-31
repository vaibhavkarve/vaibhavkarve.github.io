# vaibhavskarve.github.io

A website that will host my CV and info to latest projects.

The website can be accessed at: [vaibhavkarve.github.io](https://vaibhavkarve.github.io "vaibhavkarve.github.io").

## Editing the website

The pages are written in [Pandoc Markdown](https://pandoc.org/MANUAL.html#pandocs-markdown)
and live in `md/`. The build writes the finished website to `_site/`, which is not committed.

1. Install [Pandoc](https://pandoc.org/installing.html) (version 3.5 or newer; the one packaged by your Linux distribution may be too old) and, optionally,
   [just](https://just.systems/).
2. Edit or add a `.md` file in `md/`.
3. Run `just serve` to build the website and preview it at <http://localhost:8000>, or `./build.sh` to only build it.
4. Commit the changes in `md/`. The website updates a few minutes after they reach `master`.

Write math as `$x$` or `$$x$$`. Images, PDFs and CSS also go in `md/`, and the build copies them to `_site/`.
Name the language of a code block, as in ```` ```python ````, to have it highlighted. Pandoc does not know Coq or Lean, so their rules are in `pandoc/syntax/`.
The sitemap is generated from the page titles, along with `sitemap.xml` for search engines.

Each page starts with a header:

```yaml
---
title: "Page title"
subtitle: "Optional line under the title"
description: "One sentence for search results and link previews"
image: img/plot.png    # picture for link previews, 1200 by 630 pixels; leave out for the standard one
image-alt: "A plot"    # describes that picture
toc-depth: 2           # levels in the table of contents; leave out for no table
number-sections: false # leave out to number the sections
home-link: false       # leave out to show the Home link
notes: true            # reading layout for long pages with math and code (css/notes.css)
profile: true          # only on the home page: describes Vaibhav to search engines and shows the graph in bold
emphasis-lang: de      # the language of *emphasized* words, if it is not English
---
```

A link whose text mentions one of Vaibhav's projects, such as normal-form, gets that project's small logo in front of it.
To add a project, put its logo in `pandoc/icons/` and its name in the list at the top of `pandoc/links.lua`.

To show a small drawing that follows the light and dark themes, save it as `pandoc/drawings/torus.svg` and write `[]{.drawing name="torus"}`.

Page layout is in `pandoc/template.html` and Pandoc's options are in `pandoc/defaults.yaml`.

## Checks

GitHub Actions runs these on every pull request and on every push to `master`:

- **Lint:** the build script, the justfile, the workflows, the Markdown and the CSS.
- **Build:** `build.sh` must succeed, its HTML must be valid, and every link between the site's own pages, files and sections must work.

When both pass on `master`, the same workflow publishes the site to GitHub Pages.
This needs the Pages source in the repository settings to stay on "GitHub Actions".

Links to other websites are checked once a week, because they can break without any change here.

To run the Markdown, CSS and HTML checks on your computer, install [Node.js](https://nodejs.org/) and Java, then run `npm ci`, `./build.sh` and `npm run lint`.
To check the links, install [lychee](https://lychee.cli.rs/) and, after a build, run `lychee --offline --include-fragments --no-ignore --root-dir "$PWD/_site" _site`
