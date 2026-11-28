#import "../config.typ": *

#h1((en: [📥 download PDF version of the book]),
  offset: whole
)

#let url_pdf = (if lang == "en" { "" } else { "../" }) + "book_"+lang+".pdf"
#tr(
en: [
  You can download the PDF version of this book here: #link(url_pdf)[Download]
])
