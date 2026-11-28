#import "../../config.typ": *

#h1((
  en: [Timers],
  ru: [Таймеры],
), offset: whole)

#tr(
en: [
  One of the big advantages of a "bare-metal" embedded system is that you
  control everything that happens on your machine. This allows you to have
  really precise control of time: nothing will slow you down unless you
  let it.
],
ru: [
  Одно из главных преимуществ «bare-metal» встраиваемой системы в том, что
  вы контролируете всё, что происходит на вашем устройстве. Это позволяет
  очень точно управлять временем: ничто не замедлит вас, пока вы сами
  этого не допустите.
])

#tr(
en: [
  However, we've seen that if we really want to get time right, we
  probably need help. Embedded MCUs like the nRF52833 all provide this
  kind of help in the form of "timers". A timer is a peripheral that, as
  its name implies, acts like a little clock that keeps very precise track
  of time.
],
ru: [
  Однако, как мы видели, если действительно хотим отмерять время
  правильно, без помощи, скорее всего, не обойтись. Встраиваемые MCU вроде
  nRF52833 предоставляют такую помощь в виде «таймеров». Таймер --- это
  периферийное устройство, которое, как следует из названия, работает как
  маленькие часы, очень точно отсчитывающие время.
])

#tr(
en: [
  The nRF52833 contains four timers. If you look at the documentation for
  the chip, you'll find that they are pretty complicated to set up and
  use. Luckily, the HAL provides a wrapper around timers that makes common
  uses easy. The most common use of a timer is to delay for a precise
  amount of time: just what our `wait()` function of the previous sections
  was trying to do.
],
ru: [
  В nRF52833 есть четыре таймера. Если заглянуть в документацию чипа,
  окажется, что настраивать и использовать их довольно сложно. К счастью,
  HAL предоставляет обёртку над таймерами, которая упрощает типичные
  сценарии. Самое частое применение таймера --- отсчитывать точный
  промежуток времени, именно это и пытался делать наш `wait()` в
  предыдущих разделах.
])

#tr(
en: [
  Take a look at `examples/timer-blinky.rs`. This code sets up a timer and
  uses it to delay for 500ms (0.5s) between each toggle.
],
ru: [
  Посмотрите `examples/timer-blinky.rs`. Этот код настраивает таймер и
  использует его, чтобы делать паузу 500 мс (0,5 с) между переключениями.
])

#insert-code(read("examples/timer-blinky.rs"))

#tr(
en: [
  Run this code with `cargo run --release --example timer-blinky` and time
  it with a stopwatch. You'll find that it is exactly one second for each
  on-off cycle.
],
ru: [
  Запустите этот код командой `cargo run --release --example timer-blinky`
  и засеките время секундомером. Вы увидите, что каждый цикл «вкл ---
  выкл» длится ровно одну секунду.
])

#tr(
en: [
  Things you might notice:
  - We need to use the `embedded_hal::Delay` trait to get the `delay_ms()`
    method we're using.
  - As before, we dig the peripheral out of the PAC peripherals struct and
    give it to the HAL.
],
ru: [
  Вы могли заметить следующее:
  - Чтобы использовать метод `delay_ms()`, нужно подключить трейт
    `embedded_hal::Delay`.
  - Как и раньше, мы достаём периферию из структуры PAC и передаём её в
    HAL.
])

#tr(
en: [
  Now we have a production-quality blinky. Let's talk a bit about the
  implications of all this.
],
ru: [
  Теперь у нас мигалка промышленного качества. Поговорим немного о том,
  что из этого следует.
])
