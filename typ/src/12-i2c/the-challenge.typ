#import "../../config.typ": *

#h1((
  en: [The challenge],
  ru: [Задание],
), offset: whole)

#tr(
en: [
  The challenge for this chapter is to build a small application that
  communicates with the outside world via the serial interface introduced
  in the last chapter. It should expect to receive the commands "mag" for
  magnetometer as well as "acc" for accelerometer from the serial port. It
  should then be able to send the corresponding sensor data to the serial
  port in response.
],
ru: [
  Задание этой главы --- написать небольшую программу, которая
  обменивается данными с внешним миром через последовательный интерфейс из
  предыдущей главы. Она должна принимать из последовательного порта
  команды «mag» (магнитометр) и «acc» (акселерометр). В ответ программа
  должна отправлять в последовательный порт соответствующие данные
  датчика.
])

#let url_lsm303 = "https://www.st.com/resource/en/datasheet/lsm303agr.pdf"
#tr(
en: [
  This time no template code will be provided since all you need is
  already provided in the #link(<uart>)[UART] and this
  chapter. However, here are a few clues:
  - You might be interested in `core::str::from_utf8` to convert the bytes
    in the buffer to a `&str`, since we need to compare with `"mag"` and
    `"acc"`.
  - You will have to read the documentation for the magnetometer API and
    functionality. While the `lsm303agr` crate provides the API interface,
    the #link(url_lsm303)[LSM303AGR datasheet]
    details the sensor's magnetic field measurement parameters. See pages
    13-15 for sensor characteristics and, importantly, pages 66-67 for the
    output register format.
],
ru: [
  На этот раз шаблона кода не будет: всё, что нужно, уже есть в главах
  #link(<uart>)[UART] и в этой. Однако вот несколько
  подсказок:
  - Вам может пригодиться `core::str::from_utf8`, чтобы преобразовать
    байты из буфера в `&str`: ведь нужно сравнивать их со строками `"mag"`
    и `"acc"`.
  - Придётся почитать документацию по API и возможностям магнитометра.
    Интерфейс API предоставляет крейт `lsm303agr`, а
    #link(url_lsm303)[даташит LSM303AGR]
    описывает параметры измерения магнитного поля датчиком. Характеристики
    датчика --- на страницах 13--15, а самое важное --- на страницах
    66--67, где описан формат выходных регистров.
])
