#import "../../config.typ": *

#h1((
  en: [The Challenge],
  ru: [Задание],
), offset: whole)

#tr(
en: [
  We'll use some fancy math to get the precise angle that the magnetic
  field forms with the X and Y axes of the magnetometer. This will allow
  us to figure out which LED is pointing north.
],
ru: [
  Воспользуемся немного сложной математикой, чтобы получить точный угол,
  который магнитное поле образует с осями X и Y магнитометра. Это позволит
  определить, какой светодиод указывает на север.
])

#let (src, alt) = ("../assets/Atan2_60.svg", "atan2")
#link("https://commons.wikimedia.org/wiki/File:Atan2_60.svg", if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
    height: 360,
    class: "white_bg",
  )
} else {
  figure(
    image(
      src,
      height: 20.4em,
    ),
    caption: alt,
  )
})

#tr(
en: [
  We'll use the `atan2` function. This function returns an angle in the
  `-PI` to `PI` range. The graphic below shows how this angle is measured:
],
ru: [
  Будем использовать функцию `atan2`. Она возвращает угол в диапазоне от
  `-PI` до `PI`. На схеме ниже показано, как измеряется этот угол:
])

#tr(
en: [
  Although not explicitly shown, in this graph the X axis points to the
  right and the Y axis points up. Note that our coordinate system is
  rotated 180° from this.
],
ru: [
  Хотя это и не показано явно, на этом графике ось X направлена вправо, а
  ось Y --- вверх. Обратите внимание, что наша система координат повёрнута
  на 180° относительно этой.
])

#tr(
en: [
  Here's the starter code (in `templates/compass.rs`). `theta`, in
  radians, has already been computed. You need to pick which LED to turn
  on based on the value of `theta`.
],
ru: [
  Вот стартовый код (`templates/compass.rs`). `theta` в радианах уже
  вычислен. Нужно выбрать, какой светодиод включить, исходя из значения
  `theta`.
])

#insert-code(read("templates/compass.rs"))

#tr(
en: [
  Suggestions/tips:
  - A whole circle rotation equals 360 degrees.
  - `PI` radians is equivalent to 180 degrees.
  - If `theta` is zero, which direction are you pointing at?
  - If `theta` is instead very close to zero, which direction are you
    pointing at?
  - If `theta` keeps increasing, at what value should you change the
    direction
],
ru: [
  Подсказки:
  - Полный оборот составляет 360 градусов.
  - `PI` радиан соответствуют 180 градусам.
  - Если `theta` равен нулю, в каком направлении вы смотрите?
  - Если `theta` очень близок к нулю, в каком направлении вы смотрите?
  - Если `theta` продолжает расти, при каком значении нужно поменять
    направление?
])
