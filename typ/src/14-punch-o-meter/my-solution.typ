#import "../../config.typ": *

#h1((
  en: [My solution],
), offset: whole)

#tr(
en: [
  Here's my solution (`src/main.rs`). Note that you can get quite high G
  values by rapping the edge of your MB2 on a table. Note also that this
  can break the accelerometer, so probably don't?
])

#insert-code(read("src/main.rs"))
