#import "../../config.typ": *

#h1((
  en: [Portability],
  ru: [Переносимость],
), offset: whole)

#tr(
en: [
  (This section is optional. Feel free to skip to the
  #link(<board-support-crate>)[next section], where we clean our code
  up a bit and call it a day.)
],
ru: [
  (Этот раздел необязательный. Можете смело перейти к
  #link(<board-support-crate>)[следующему разделу], где мы немного
  почистим код и на этом закончим.)
])

#tr(
en: [
  You may wonder whether all this fancy ecosystem is worth its weight. The
  setup for our blinky is pretty fancy, and uses a lot of Rust crates and
  features for such a simple job.
],
ru: [
  Возможно, вы задаётесь вопросом, стоит ли вся эта продвинутая экосистема
  своих усилий. Настройка нашей мигалки довольно замысловата и использует
  много крейтов и возможностей Rust для такой простой задачи.
])

#tr(
en: [
  One cool advantage, though, is that our code becomes really portable. On
  a different board, the setup may be different, but the actual blinky
  loop is identical!
],
ru: [
  Но у этого есть и приятный плюс: наш код становится по-настоящему
  переносимым. На другой плате настройка может отличаться, но сам цикл
  мигалки будет точно таким же!
])

#tr(
en: [
  Let's take a look at a blinky for the Sipeed Longan Nano. This is a
  little \$5 board that, like the MB2, is an embedded board with an MCU.
  Otherwise, it is completely different: different processor (the
  GD32VF103, with a RISC-V instruction set entirely unlike the Arm
  instruction set we're using), different peripherals, different board.
  But it has an LED attached to a GPIO pin, so we can blinky it.
],
ru: [
  Посмотрим на мигалку для Sipeed Longan Nano. Это небольшая плата
  примерно за 5 долларов, которая, как и MB2, является встраиваемой платой
  с MCU. А во всём остальном она совершенно другая: другой процессор
  (GD32VF103 с системой команд RISC-V, совсем не похожей на Arm, которую
  используем мы), другая периферия, другая плата. Но к ней подключён
  светодиод через GPIO-вывод, так что её тоже можно заставить мигать.
])

#insert-code(read("nanoblinky.rs"))

#tr(
en: [
  The differences in setup here are partly because different hardware, and
  partly because this code uses an older HAL crate that hasn't yet been
  updated for `embedded-hal` 1.0. Yet the main loop is identical as
  advertised, and the rest of the code is pretty recognizable. Because of
  the portability provided by Rust's easy cross-compilation and the
  embedded Rust ecosystem, blinky is just blinky.
],
ru: [
  Различия в настройке объясняются отчасти разным железом, а отчасти тем,
  что этот код использует более старый HAL-крейт, который ещё не обновлён
  под `embedded-hal` 1.0. Тем не менее основной цикл, как и обещано,
  идентичен, а остальной код довольно узнаваем. Благодаря переносимости,
  которую дают простая кросс-компиляция Rust и экосистема встраиваемого
  Rust, мигалка остаётся мигалкой.
])

#let ln_nanoblinky = link("https://github.com/pdx-cs-rust/nanoblinky")[nanoblinky]
#tr(
en: [
  You can find a complete working #ln_nanoblinky example on GitHub,
  if you want to see all the details or even get your own board
  and try it yourself.
],
ru: [
  Полный рабочий пример #ln_nanoblinky есть на
  GitHub: если хотите увидеть все детали или даже купить собственную плату
  и попробовать самостоятельно --- пожалуйста.
])
