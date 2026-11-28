#import "../../config.typ": *

#h1((
  en: [My solution],
  ru: [Моё решение],
), offset: whole)

#tr(
en: [
  Here's my solution (in `src/main.rs`). Hopefully that was pretty easy.
  You'll soon see that simple polling like this is not very practical.
],
ru: [
  Вот моё решение (в `src/main.rs`). Надеюсь, оно было не слишком сложным.
  Вы скоро увидите, что простой опрос, как здесь, не очень практичен.
])

#insert-code(read("src/main.rs"))
