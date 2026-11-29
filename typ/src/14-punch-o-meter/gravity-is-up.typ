#import "../../config.typ": *

#h1((
  en: [Gravity is up?],
  ru: [Где верх?],
), offset: whole)

#tr(
en: [
  What's the first thing we'll do?
],
ru: [
  Что мы сделаем в первую очередь?
])

#tr(
en: [
  Perform a sanity check!
],
ru: [
  Проверим здравый смысл!
])

#tr(
en: [
  You should already be able to write a program that continuously prints
  the accelerometer data on the RTT console from the
  #link(<i2c>)[I2C chapter]. Mine is in
  `examples/show-accel.rs` in that chapter. Do you observe something
  interesting even when holding the board parallel to the floor with the
  back side facing up? (Remember that the accelerometer is mounted on the
  back of the board, so holding it upside-down like this makes the Z axis
  point up.)
],
ru: [
  Вы уже должны уметь написать программу, которая непрерывно выводит
  данные акселерометра в консоль RTT, --- см.
  #link(<i2c>)[главу про I2C]. Моя программа находится в
  `examples/show-accel.rs` в той главе. Замечаете ли вы что-нибудь
  интересное, даже если держать плату параллельно полу обратной стороной
  вверх? (Помните, что акселерометр установлен на обратной стороне платы,
  так что при таком положении «вверх ногами» ось Z смотрит вверх.)
])

#tr(
en: [
  What you should see when holding the board like this is that both the X
  and Y values are rather close to 0, while the Z value is at around 1000.
  Which is weird: the board is not moving, yet its acceleration is
  non-zero. What's going on? This must be related to the gravity, right?
  Because the acceleration of gravity is `1 g` (aha, `1 g` = -1000 from
  the accelerometer). But the gravity pulls objects downwards so the
  acceleration along the Z axis should be positive, not negative.
],
ru: [
  Держа плату так, вы должны увидеть, что значения X и Y довольно близки к
  0, а значение Z --- около 1000. Это странно: плата не движется, но её
  ускорение ненулевое. В чём дело? Наверное, дело в гравитации, верно?
  Ведь ускорение свободного падения равно `1 g` (ага, `1 g` = -1000 у
  акселерометра). Но гравитация тянет предметы вниз, поэтому ускорение по
  оси Z должно было бы быть положительным, а не отрицательным.
])

#tr(
en: [
  Did the program get the Z axis backwards? Nope, you can test rotating
  the board to align the gravity to the X or Y axis but the acceleration
  measured by the accelerometer is always pointing up.
],
ru: [
  Может, программа перепутала направление оси Z? Нет: можно проверить,
  поворачивая плату так, чтобы гравитация оказалась вдоль оси X или Y, ---
  но ускорение, которое измеряет акселерометр, всегда направлено вверх.
])

#tr(
en: [
  What happens here is that the accelerometer is measuring the
  _proper acceleration_ of the board, not the acceleration _you_
  are observing. This proper acceleration is the acceleration of the board
  as seen from an observer that's in free fall. An observer that's in free
  fall is moving toward the center of the Earth with an acceleration of
  `1g`\; from its point of view the board is actually moving upwards (away
  from the center of the Earth) with an acceleration of `1g`. And that's
  why the proper acceleration is pointing up. This also means that if the
  board was in free fall, the accelerometer would report a proper
  acceleration of zero. Please, don't try that at home. Or do, if you're
  willing to risk your MB2 by dropping it.
],
ru: [
  Происходит вот что: акселерометр измеряет _собственное ускорение_
  платы, а не то ускорение, которое наблюдаете _вы_. Собственное
  ускорение --- это ускорение платы с точки зрения наблюдателя в свободном
  падении. Наблюдатель в свободном падении движется к центру Земли с
  ускорением `1g`; с его точки зрения плата на самом деле движется вверх
  (от центра Земли) с ускорением `1g`. Вот почему собственное ускорение
  направлено вверх. Это также означает, что если бы плата находилась в
  свободном падении, акселерометр показывал бы собственное ускорение,
  равное нулю. Пожалуйста, не пробуйте это дома. Или пробуйте, если готовы
  рискнуть своим MB2, уронив его.
])

#tr(
en: [
  Yes, physics is hard. Let's move on.
],
ru: [
  Да, физика --- штука непростая. Пойдём дальше.
])
