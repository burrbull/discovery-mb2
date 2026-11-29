#import "../../config.typ": *

#h1((
  en: [My Solution],
  ru: [Моё решение],
), offset: whole)

#tr(
en: [
  Here's my solution (in `src/main.rs`):
],
ru: [
  Вот моё решение (в `src/main.rs`):
])

#insert-code(read("src/main.rs"))
