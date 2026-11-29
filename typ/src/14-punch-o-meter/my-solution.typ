#import "../../config.typ": *

#h1((
  en: [My solution],
  ru: [Моё решение],
), offset: whole)

#tr(
en: [
  Here's my solution (`src/main.rs`). Note that you can get quite high G
  values by rapping the edge of your MB2 on a table. Note also that this
  can break the accelerometer, so probably don't?
],
ru: [
  Вот моё решение (`src/main.rs`). Обратите внимание: довольно большие
  значения g можно получить, постучав краем MB2 по столу. Заметьте также,
  что так можно сломать акселерометр, так что, пожалуй, лучше не стоит?
])

#insert-code(read("src/main.rs"))
