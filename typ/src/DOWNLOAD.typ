#import "../config.typ": *

#h1((
  en: [📥 download PDF version of the book],
  ru: [📥 Скачать книгу в формате PDF],
), offset: whole)

#let url_pdf = root_prefix + "book_"+lang+".pdf"
#tr(
en: [
  You can download the PDF version of this book here: #link(url_pdf)[Download]
],
ru: [
  Версию этой книги в формате PDF можно скачать здесь: #link(url_pdf)[Скачать]
])
