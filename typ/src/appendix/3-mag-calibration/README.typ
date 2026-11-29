#import "../../../config.typ": *

#h1((
  en: [Magnetometer Calibration],
  ru: [Калибровка магнитометра],
))
<mag-calibration>

#tr(
en: [
  One very important thing to do before using a sensor and trying to
  develop an application using it is verifying that it's output is
  actually correct. If this does not happen to be the case we need to
  calibrate the sensor. Alternatively the sensor could be broken:
  health-checking sensors before and during use is a really good idea when
  possible.
],
ru: [
  Очень важно перед использованием датчика и разработкой приложения с ним
  проверить, что его данные действительно правильны. Если это не так,
  датчик нужно откалибровать. Также датчик может быть сломан: по
  возможности полезно проверять работоспособность датчиков до и во время
  использования.
])

#tr(
en: [
  In my case, on two different MB2s the LSM303AGR's magnetometer without
  calibration is quite a bit off. (I also have one where the z-axis
  appears to be broken; the manufacturer has some extra hardware and a
  process to help detect this, but we won't deal with that complexity
  here.)
],
ru: [
  В моём случае на двух разных MB2 магнитометр LSM303AGR без калибровки
  заметно врёт. (У меня есть ещё один, у которого, похоже, сломана ось Z;
  у производителя есть дополнительное оборудование и процедура, которые
  помогают это выявить, но разбираться в этой сложности здесь мы не
  будем.)
])

#let url_2d_calibration = "https://www.st.com/resource/en/design_tip/dt0103-compensating-for-magnetometer-installation-error-and-hardiron-effects-using-accelerometerassisted-2d-calibration-stmicroelectronics.pdf"
#tr(
en: [
  There is a manufacturer-specified procedure for calibrating the
  magnetometer. The calibration involves quite a bit of math (matrices) so
  we won't cover it in detail here: this #link(url_2d_calibration)[Design Note]
  describes the procedure if you are interested in the details.
],
ru: [
  У производителя есть описанная процедура калибровки магнитометра.
  Калибровка включает довольно много математики (матрицы), поэтому
  подробно разбирать её здесь не будем: если интересны детали, в этой
  #link(url_2d_calibration)[технической заметке] описана процедура.
])

#let url_compass_calibrator = "https://github.com/lancaster-university/codal-microbit-v2/blob/006abf5566774fbcf674c0c7df27e8a9d20013de/source/MicroBitCompassCalibrator.cpp"
#tr(
en: [
  Luckily for us, the CODAL group that built the original C++ software for
  the micro:bit already implemented the manufacturer calibration mechanism
  (or something similar) in C++ over #link(url_compass_calibrator)[here].
],
ru: [
  К счастью, группа CODAL, которая создала исходное программное
  обеспечение micro:bit на C++, уже реализовала механизм калибровки
  производителя (или что-то похожее) на C++
  #link(url_compass_calibrator)[здесь].
])

#tr(
en: [
  You can find a translation of this C++ calibration to Rust in
  `src/lib.rs`. Note that this is a translation from Matlab to C++ to
  Rust, and that it makes some interesting choices. In particular, when
  reading calibrated values _the axes are flipped_ so that viewed
  from the top with the USB connector forward the X, Y and Z axes of the
  calibrated value are in "standard" (right, forward, up) orientation.
],
ru: [
  Перевод этой калибровки с C++ на Rust находится в `src/lib.rs`. Обратите
  внимание, что это перевод с Matlab на C++, а затем на Rust, и в нём
  сделаны некоторые интересные решения. В частности, при чтении
  откалиброванных значений _оси переворачиваются_, так что при
  взгляде сверху, с USB-разъёмом вперёд, оси X, Y и Z откалиброванного
  значения имеют «стандартную» ориентацию (вправо, вперёд, вверх).
])

#tr(
en: [
  The usage of this calibrator is demonstrated in `src/main.rs` here.
],
ru: [
  Использование этого калибратора показано в `src/main.rs`.
])

#tr(
en: [
  The way the user does the calibration is shown in this video from the
  C++ version. (Ignore the initial printing --- the calibration starts
  about halfway through.)
],
ru: [
  Как пользователь проводит калибровку, показано в этом видео из версии на
  C++. (Начальный вывод можно пропустить: калибровка начинается примерно
  на середине.)
])

#if tgt == "html" {
  video(
    "https://video.microbit.org/support/compass+calibration.mp4",
    loop: true,
    autoplay: true,
  )
}

#tr(
en: [
  You have to tilt the micro:bit until all the LEDs on the LED matrix
  light up. The blinking cursor shows the current target LED.
],
ru: [
  Нужно наклонять micro:bit, пока не загорятся все светодиоды матрицы.
  Мигающий курсор показывает текущий целевой светодиод.
])

#tr(
en: [
  Note that the calibration matrix is printed by the demo program. This
  matrix can be hard-coded into a program such as the [chapter 12]
  compass program (or stored in flash somewhere somehow) to avoid the need
  to recalibrate every time the user runs the program.
],
ru: [
  Обратите внимание: матрица калибровки выводится демонстрационной
  программой. Эту матрицу можно «зашить» прямо в программу, например в
  компас из #link(<led-compass>)[главы 13] (или как-то
  сохранить во флеш-памяти), чтобы не калибровать датчик при каждом
  запуске программы.
])
