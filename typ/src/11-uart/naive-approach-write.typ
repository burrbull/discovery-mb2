#import "../../config.typ": *

#h1((
  en: [Naive approach and `write!`],
  ru: [Наивный подход и `write!`],
), offset: whole)

= #tr(
  en: [Naive approach],
  ru: [Наивный подход],
)

#tr(
en: [
  You probably came up with a program similar to the following
  (`examples/naive-send-string.rs`):
],
ru: [
  Скорее всего, вы написали программу, похожую на следующую
  (`examples/naive-send-string.rs`):
])

#insert-code(read("examples/naive-send-string.rs"))

#tr(
en: [
  While this is a perfectly valid implementation, at some point you might
  want to have all the nice perks of `print!` such as argument formatting
  and so on. If you are wondering how to do that, read on.
],
ru: [
  Это вполне рабочая реализация, но рано или поздно может понадобиться всё
  то приятное, что есть у `print!`, например форматирование аргументов и
  т. д. Если вам интересно, как это сделать, читайте дальше.
])

= #tr(
  en: [`write!` and `core::fmt::Write`],
  ru: [`write!` и `core::fmt::Write`],
)

#tr(
en: [
  The `core::fmt::Write` trait allows us to use any struct that implements
  it in basically the same way as we use `print!` in the `std` world. In
  this case, the `Uart` struct from the `nrf` HAL does implement
  `core::fmt::Write` so we can refactor our previous program into this
  (`examples/send-string.rs`):
],
ru: [
  Трейт `core::fmt::Write` позволяет использовать любую структуру, которая
  его реализует, практически так же, как мы используем `print!` в мире
  `std`. В данном случае структура `Uart` из HAL `nrf` реализует
  `core::fmt::Write`, поэтому мы можем переписать нашу прошлую программу
  так (`examples/send-string.rs`):
])

#insert-code(read("examples/send-string.rs"))

#tr(
en: [
  If you flash this program onto your micro:bit, you'll see that it is
  functionally equivalent to the iterator-based program you came up with.
],
ru: [
  Если прошить эту программу на micro:bit, вы увидите, что по
  функциональности она эквивалентна программе на итераторах, которую вы
  написали.
])
