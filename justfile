# Files and Constants
# ===================

cv_source := "~/org/ref/cv/cv.pdf"
cv_sink := "md/CV.pdf"
teaching_statement_source := "~/org/ref/teaching_statement_jan_2021/teaching_statement_jan_2021.pdf"
teaching_statement_sink := "md/Teaching_Philosophy_Statement.pdf"

# Recipes
# =======


# List all the just recipes.
list:
	@just --list

# Locally update html files using markdown files as source.
htmls:
	./build.sh


# Locally update and publish the website
website: pdfs htmls
	git add md *.pdf *.html */*.html css img
	# To update the website, please git commit and push manually.

# Locally update all the pdf documents linked on the website.
pdfs:
	cp {{cv_source}} {{cv_sink}}
	cp {{teaching_statement_source}} {{teaching_statement_sink}}

# Preview the website at http://localhost:8000
serve: htmls
	python3 -m http.server 8000
