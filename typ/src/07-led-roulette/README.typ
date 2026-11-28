#import "../../config.typ": *

#h1((
  en: [LED roulette],
  ru: [LED-рулетка],
))
<led-roulette>

#tr(
en: [
  Alright, let's build a "real" application. The goal is to get to this
  display of spinning lights:
],
ru: [
  Ну что ж, давайте построим «настоящее» приложение. Цель --- получить вот
  такой дисплей с бегущими огоньками:
])

#if tgt == "html" {
  video(
    root_prefix + "../assets/roulette_fast.mp4",
    width: 500,
    loop: true,
    autoplay: true,
  )
}

#tr(
en: [
  Since working with the LED pins separately is quite annoying (especially
  if you have to use basically all of them like here) you can use the
  `microbit-v2` BSP crate, discussed previously, to work with the MB2's
  LED "display". It works like this (`examples/light-it-all.rs`):
],
ru: [
  Работать с выводами светодиодов по отдельности довольно утомительно
  (особенно если, как здесь, нужны почти все), поэтому можно
  воспользоваться BSP-крейтом `microbit-v2`, о котором говорили ранее, и
  работать со светодиодным «дисплеем» MB2. Это выглядит так
  (`examples/light-it-all.rs`):
])

#insert-code(read("examples/light-it-all.rs"))

#tr(
en: [
  The Rust array `light_it_all` shown in the example contains 1 where the
  LED is on and 0 where it is off. The call to `show()` takes a timer for
  the BSP display code to use for delaying, a _copy_ of the array,
  and a length of time in milliseconds to show this display before
  returning.
],
ru: [
  Массив Rust `light_it_all` из примера содержит 1 там, где светодиод
  горит, и 0 там, где он выключен. Вызов `show()` принимает таймер,
  который код дисплея BSP использует для задержек, #emph[копию] массива и
  время в миллисекундах, в течение которого показывается этот узор, прежде
  чем функция вернёт управление.
])
