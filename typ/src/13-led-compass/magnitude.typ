#import "../../config.typ": *

#h1((
  en: [Magnitude],
  ru: [Модуль вектора],
), offset: whole)

#let ln_magnetic_field = link("https://docs.rs/lsm303agr/1.1.0/lsm303agr/struct.Lsm303agr.html#method.magnetic_field")[`magnetic_field()`]
#tr(
en: [
  How strong is the Earth's magnetic field? According to the documentation
  about the #ln_magnetic_field
  method the `x` `y` `z` values we are getting are in nanoteslas. That
  means the only thing we have to compute in order to get the magnitude of
  the magnetic field in nanoteslas is the magnitude of the 3D vector that
  our `x` `y` `z` values describe. As you might remember from school this
  is simply:
],
ru: [
  Насколько сильно магнитное поле Земли? Согласно документации к методу
  #ln_magnetic_field,
  значения `x`, `y`, `z`, которые мы получаем, выражены в нанотеслах.
  Значит, чтобы получить величину магнитного поля в нанотеслах, нужно
  вычислить только модуль трёхмерного вектора, который описывают наши
  значения `x`, `y`, `z`. Как вы, возможно, помните из школы, он равен:
])

```rust
use libm::sqrtf;
let magnitude = sqrtf(x * x + y * y + z * z);
```

#let ln_libm = link("https://crates.io/crates/libm")[libm]
#tr(
en: [
  Rust does not have floating-point math functions such as `sqrtf()` in
  `core`, so our `no_std` program has to get an implementation from
  somewhere. We use the #ln_libm crate for this.
],
ru: [
  В `core` у Rust нет математических функций для чисел с плавающей точкой,
  таких как `sqrtf()`, поэтому наша программа `no_std` должна взять их
  реализацию откуда-то. Для этого мы используем крейт #ln_libm.
])

#tr(
en: [
  Putting all this together in a program (`examples/magnitude.rs`):
],
ru: [
  Соберём всё это в программу (`examples/magnitude.rs`):
])

#insert-code(read("examples/magnitude.rs"))

#tr(
en: [
  Run this with `cargo run --example magnitude`.
],
ru: [
  Запустите её командой `cargo run --example magnitude`.
])

#tr(
en: [
  This program will report the magnitude (strength) of the magnetic field
  in nanotesla (`nT`) and milligauss (`mG`, where 1 `mG` = 100 `nT`). The
  magnitude of the Earth's magnetic field is in the range of `250 mG` to
  `650 mG` (the magnitude varies depending on your geographical location)
  so you ideally would see a value vaguely in that range. Your value will
  likely be off quite a bit because the sensor has not been calibrated:
  see #link(<mag-calibration>)[appendix 3] for
  calibration. With calibration, I see a magnitude of around `340 mG`.
],
ru: [
  Программа выводит величину (силу) магнитного поля в нанотеслах (`nT`) и
  миллигауссах (`mG`, где 1 `mG` = 100 `nT`). Величина магнитного поля
  Земли лежит в диапазоне от `250 mG` до `650 mG` (она зависит от
  географического положения), так что в идеале вы должны увидеть значение
  примерно в этом диапазоне. Ваше значение, скорее всего, будет заметно
  отличаться, потому что датчик не откалиброван: о калибровке см.
  #link(<mag-calibration>)[приложение 3]. После
  калибровки у меня получается величина около `340 mG`.
])

#tr(
en: [
  Some questions:
  - Without moving the board, what value do you see? Do you always see the
    same value?
  - If you rotate the board, does the magnitude change? Should it change?
],
ru: [
  Несколько вопросов:
  - Какое значение вы видите, не двигая плату? Всегда ли оно одинаковое?
  - Меняется ли величина, если поворачивать плату? Должна ли она меняться?
])
