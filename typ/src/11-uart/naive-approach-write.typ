#import "../../config.typ": *

#h1((en: [Naive approach and `write!`]),
  offset: whole
)

= #tr((
  en: [Naive approach],
))

#tr((
en: [
  You probably came up with a program similar to the following
  (`examples/naive-send-string.rs`):
]))

#insert-code(read("examples/naive-send-string.rs"))

#tr((
en: [
  While this is a perfectly valid implementation, at some point you might
  want to have all the nice perks of `print!` such as argument formatting
  and so on. If you are wondering how to do that, read on.
]))

= #tr((
  en: [`write!` and `core::fmt::Write`],
))

#tr((
en: [
  The `core::fmt::Write` trait allows us to use any struct that implements
  it in basically the same way as we use `print!` in the `std` world. In
  this case, the `Uart` struct from the `nrf` HAL does implement
  `core::fmt::Write` so we can refactor our previous program into this
  (`examples/send-string.rs`):
]))

#insert-code(read("examples/send-string.rs"))

#tr((
en: [
  If you flash this program onto your micro:bit, you'll see that it is
  functionally equivalent to the iterator-based program you came up with.
]))
