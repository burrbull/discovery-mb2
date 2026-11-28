#import "../../config.typ": *

#h1((
  en: [Using a driver],
  ru: [Использование драйвера],
), offset: whole)

#let ln_lsm303 = link("https://crates.io/crates/lsm303agr")[`lsm303agr`]
#tr(
en: [
  As we already discussed in chapter 5 `embedded-hal` provides
  abstractions which can be used to write platform independent code that
  can interact with hardware. In fact all the methods we have used to
  interact with hardware in chapter
  #link(<led-roulette>)[LED roulette] and up until now in
  this chapter were from traits, defined by `embedded-hal`. Now we'll make
  actual use of the traits `embedded-hal` provides for the first time.
],
ru: [
  Как мы уже говорили в главе 5, `embedded-hal` предоставляет абстракции,
  с помощью которых можно писать не зависящий от платформы код для работы
  с оборудованием. Фактически все методы, которыми мы пользовались для
  работы с оборудованием в главе
  #link(<led-roulette>)[LED-рулетка] и вплоть до этой
  главы, были методами трейтов, определённых в `embedded-hal`. Теперь
  впервые по-настоящему воспользуемся трейтами, которые предоставляет
  `embedded-hal`.
])

#tr(
en: [
  It would be pointless to implement a driver for our LSM303AGR for every
  platform embedded Rust supports (and new ones that might eventually pop
  up). To avoid this a driver can be written that consumes generic types
  that implement `embedded-hal` traits in order to provide a platform
  agnostic version of a driver. Luckily for us this has already been done
  in the #ln_lsm303 crate.
  Hence reading the actual accelerometer and magnetometer values will now
  be basically a plug and play experience (plus reading a bit of
  documentation). In fact the `crates.io` page already provides us with
  everything we need to know in order to read accelerometer data but using
  a Raspberry Pi. We'll just have to adapt it to our chip:
],
ru: [
  Писать драйвер для LSM303AGR под каждую платформу, которую поддерживает
  встраиваемый Rust (и под новые, которые могут появиться), было бы
  бессмысленно. Чтобы этого избежать, драйвер можно написать так, чтобы он
  принимал обобщённые типы, реализующие трейты `embedded-hal`, --- тогда
  получается не зависящая от платформы версия драйвера.
  К счастью, это уже сделано в крейте #ln_lsm303. Поэтому чтение
  реальных значений акселерометра и магнитометра теперь почти работает по
  принципу «подключи и пользуйся» (плюс немного чтения документации).
  На странице `crates.io` уже есть всё, что нужно, чтобы читать данные
  акселерометра, --- но для Raspberry Pi.
  Нам остаётся адаптировать этот пример под наш чип:
])

#tr(
en: [
  Take a look at the linked page for the Raspberry Pi Linux sample code.
],
ru: [
  Посмотрите пример кода для Raspberry Pi под Linux на той странице.
])

#let ln_hal_i2c = link("https://docs.rs/embedded-hal/0.2.6/embedded_hal/blocking/i2c/index.html")[`embedded_hal::blocking::i2c`]
#tr(
en: [
  Because we already know how to create an instance of an object that
  implements the #ln_hal_i2c
  traits from the #link(<i2c-read-a-single-register>)[previous page],
  adapting the sample code is straightforward (`examples/show-accel.rs`):
],
ru: [
  Поскольку мы уже знаем, как создать объект, реализующий трейты
  #ln_hal_i2c, из #link(<i2c-read-a-single-register>)[предыдущего раздела],
  адаптировать пример просто (`examples/show-accel.rs`):
])

#insert-code(read("examples/show-accel.rs"))

#tr(
en: [
  Just like the last snippet you should just be able to try this out like
  this:
],
ru: [
  Как и в предыдущем фрагменте, попробовать эту программу можно так:
])

```console
$ cargo embed --example show-accel
```

#tr(
en: [
  Furthermore if you (physically) move around your micro:bit a little you
  should see the acceleration numbers that are being printed change.
],
ru: [
  Кроме того, если немного подвигать micro:bit (физически), вы увидите,
  как меняются выводимые значения ускорения.
])
