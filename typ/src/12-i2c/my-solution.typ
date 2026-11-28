#import "../../config.typ": *

#h1((
  en: [My solution],
  ru: [Моё решение],
), offset: whole)

#tr(
en: [
  My solution is in `src/main.rs`.
],
ru: [
  Моё решение находится в `src/main.rs`.
])

#insert-code(read("src/main.rs"))
