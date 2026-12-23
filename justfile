# Files and Constants
# ===================

cv_source := "~/org/ref/cv/cv.pdf"
cv_sink := "md/CV.pdf"
teaching_statement_source := "~/org/ref/teaching_statement_jan_2021/teaching_statement_jan_2021.pdf"
teaching_statement_sink := "md/Teaching_Philosophy_Statement.pdf"
slides_source := "~/talks/2021_04_08_phd/main.pdf"
slides_sink := "md/satisfiability/slides.pdf"
thesis_source := "~/hirani_group/home/papers/theses/vaibhav/main.pdf"
thesis_sink := "md/satisfiability/thesis.pdf"

# Recipes
# =======


# List all the just recipes.
list:
	@just --list

# Build the website in _site/ from the Markdown files.
htmls:
	./build.sh


# Copy in the latest pdf documents, build the website and stage the sources for a commit
website: pdfs htmls
	git add md
	# To update the website, please git commit and push manually.

# Locally update all the pdf documents linked on the website.
pdfs:
	cp {{cv_source}} {{cv_sink}}
	cp {{teaching_statement_source}} {{teaching_statement_sink}}
	# The leading "-" carries on if the slides or thesis are not on this computer.
	-cp {{slides_source}} {{slides_sink}}
	-cp {{thesis_source}} {{thesis_sink}}

# Update the igl2020 Lean documentation from the lean-doc branch
leandocs:
	git fetch origin lean-doc
	# find/ holds about 52,000 redirect pages that only the docs' search box uses.
	git restore --source=FETCH_HEAD --staged --worktree igl2020-docs ':!igl2020-docs/find'
	# To update the website, please git commit and push manually.

# Preview the website at http://localhost:8000
serve: htmls
	python3 -m http.server --directory _site 8000
