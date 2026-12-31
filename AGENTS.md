# AGENTS.md

Personal website of Vaibhav Karve: a static site written in Pandoc Markdown and served at <https://vaibhavkarve.github.io>.
`README.md` explains how to edit a page and lists the page header options. This file covers what is easy to get wrong.

## Where things are

- `md/`: the source of every page, plus the PDFs, images and CSS that the pages use. **Edit here.**
- `pandoc/`: the page template, Pandoc's options, the small project logos shown in front of links, the drawings, and the Lua scripts for drawings, links, tables, languages and the sitemap.
- `md/google*.html`: proves to Google Search Console that Vaibhav owns the site. Google checks it again from time to time, so don't change, rename or delete it.
- `build.sh`: turns `md/**/*.md` into HTML in `_site/` and copies everything else in `md/` to the same path there.
- `justfile`: the commands below.
- `md/js/graph.js`: moves the graph at the top of the home page. It reads the points from the drawing in `pandoc/template.html`.
- `md/js/copy.js`: adds the copy button to every code block.

`_site/` is build output. It is not committed, and every build deletes it first.

## Commands

- `just htmls`: build the site in `_site/`. Use the Pandoc version set in `.github/actions/build/action.yml`. Others can produce slightly different HTML, and versions before 3.5 do not work. `pip install pypandoc_binary==1.17` includes Pandoc 3.9.
- `just serve`: build, then preview at <http://localhost:8000>.
- `npm ci`, then `npm run lint`: check the Markdown, the CSS and the HTML in `_site/`, so build first. This needs Node.js and Java. Node.js is only for these checks, never for the build.
- `lychee --offline --include-fragments --no-ignore --root-dir "$PWD/_site" _site`: check the links within the built site.

`just pdfs`, and `just website` which runs it, copy files from Vaibhav's own computer and fail anywhere else.

## Making a change

1. Edit the files in `md/` or `pandoc/`.
2. Run `just htmls` and look at the result in `_site/`.
3. Commit only the source files.

- Merging to `master` publishes the change once the Lint and Build jobs pass. The repository is public, including this file.
- Keep existing page addresses and section links working, because other sites link to them. Renaming a file in `md/` changes its address.
- Link to other pages by their Markdown file, as in `[Git](git_workflow.md)`. The build changes the ending to `.html`.
- Page file names must not contain spaces.
- Give each page a one-sentence `description` in its header.
- Theme colors are variables at the top of `md/css/page.css`. Use them instead of fixed colors, and keep text contrast at 7:1 or more in both the light and dark themes.
- Write math as `$x$` or `$$x$$`. MathJax displays it.
- Name the language of every code block that holds code (plain output can be `text`). Coq and Lean are highlighted by `pandoc/syntax/`.
- Give a new page of notes `notes: true` in its header. It loads `md/css/notes.css`, the reading layout for long pages with math and code.
- `md/CV.pdf` is built outside this repository. Replace it only with a version whose contact details are blacked out.

## Preferences

- Use popular, free and open-source tools, and add a dependency only when it is really needed.
- Put new commands in the `justfile`, not in a makefile. Recipes may stage files but never commit or push.
- Do not change the wording, facts or dates on a page unless asked.
