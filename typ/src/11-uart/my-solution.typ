#import "../../config.typ": *

#h1((
  en: [My solution],
  ru: [Моё решение],
), offset: whole)

#tr(
en: [
  You will find my solution in `src/main.rs`:
],
ru: [
  Моё решение находится в `src/main.rs`:
])

#insert-code(read("src/main.rs"))
