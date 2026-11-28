#import "../../config.typ": *

#h1((
  en: [Toggle it],
  ru: [Переключение],
), offset: whole)

#tr(
en: [
  Let's turn the LED on and off repeatedly. That's how you make it blink,
  right?
],
ru: [
  Будем включать и выключать светодиод по очереди. Именно так он и начнёт
  мигать, верно?
])

#tr(
en: [
  In `examples/fast-blink.rs` you'll find the next iteration of our
  blinky. I've decided to make it blink the next LED over, while leaving
  the original LED on. That is an easy change.
],
ru: [
  В `examples/fast-blink.rs` находится следующая версия нашей мигалки. Я
  решил заставить мигать соседний светодиод, а исходный оставить
  включённым. Это простое изменение.
])

#insert-code(read("examples/fast-blink.rs"))

#tr(
en: [
  The `embedded-hal` crate is being used here to provide the Rust traits
  needed to set and unset the LED. This means that this part of the code
  is portable to any Rust HAL that implements the `embedded-hal` traits as
  ours does.
],
ru: [
  Здесь крейт `embedded-hal` предоставляет трейты Rust, которые нужны,
  чтобы устанавливать и сбрасывать состояние светодиода. Благодаря этому
  данная часть кода переносима на любой HAL на Rust, который реализует
  трейты `embedded-hal`, как и наш.
])

#tr(
en: [
  But wait: neither LED is blinking! The second one is slightly dimmer
  than the first one, but they are both solidly on… or are they? Out of
  the box, the MB2 executes 64 _million_ instructions per second.
  Let's assume it takes a few dozen instructions under the hood to turn
  the LED on or off. (Maybe possibly that many compiled in debug mode,
  though way less in release mode. Though the pins take a while to change
  state. I don't know.) Anyhow, that second LED is actually turning on and
  off hundreds of thousands of times --- perhaps millions of times ---
  every second. Your eye just can't keep up.
],
ru: [
  Но постойте: ни один светодиод не мигает! Второй горит чуть тусклее
  первого, но оба светятся ровно… или всё-таки нет? По умолчанию MB2
  выполняет 64 _миллиона_ инструкций в секунду. Допустим, включение
  или выключение светодиода «под капотом» занимает несколько десятков
  инструкций. (Возможно, столько в отладочной сборке, а в релизной ---
  гораздо меньше. К тому же выводам нужно время, чтобы сменить состояние.
  Точно не знаю.) В любом случае второй светодиод включается и выключается
  сотни тысяч, а то и миллионы раз в секунду. Глаз просто не успевает за
  этим.
])

#tr(
en: [
  We'll need to wait a while between toggles. Turns out waiting is the
  hardest part.
],
ru: [
  Между переключениями нужна пауза. Оказывается, ждать --- самая сложная
  часть.
])
