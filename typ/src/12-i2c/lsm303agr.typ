#import "../../config.typ": *

#h1([LSM303AGR]), offset: whole)

#tr(
en: [
  Both of the motion sensors on the micro:bit, the magnetometer and the
  accelerometer, are packaged in a single component: the LSM303AGR
  integrated circuit. These two sensors can be accessed via an I2C bus.
  Each sensor behaves like an I2C target and has a _different_
  address.
],
ru: [
  Оба датчика движения micro:bit --- магнитометр и акселерометр ---
  упакованы в один компонент: интегральную схему LSM303AGR. К этим двум
  датчикам можно обратиться по шине I2C. Каждый датчик ведёт себя как
  target I2C и имеет _свой_ адрес.
])

#tr(
en: [
  Each sensor has its own memory where it stores the results of sensing
  its environment. Our interaction with these sensors will mainly involve
  reading their memory.
],
ru: [
  У каждого датчика есть собственная память, где хранятся результаты
  измерений окружающей среды. Наше взаимодействие с датчиками будет в
  основном сводиться к чтению этой памяти.
])

#tr(
en: [
  The memory of these sensors is modeled as byte addressable registers.
  These sensors can be configured too; that's done by writing to their
  registers. So, in a sense, these sensors are very similar to the
  peripherals _inside_ the microcontroller. The difference is that
  their registers are not mapped into the microcontrollers' memory.
  Instead, their registers have to be accessed via the I2C bus.
],
ru: [
  Память этих датчиков организована как регистры с адресацией по байтам.
  Датчики можно и настраивать, для этого в их регистры производится
  запись. Так что в некотором смысле эти датчики очень похожи на периферию
  _внутри_ микроконтроллера. Разница в том, что их регистры не
  отображаются в память микроконтроллера. Вместо этого к ним приходится
  обращаться по шине I2C.
])

#let url_lsm303 = "https://www.st.com/resource/en/datasheet/lsm303agr.pdf"
#tr(
en: [
  The main source of information about the LSM303AGR is its
  #link(url_lsm303)[Data Sheet].
  Read through it to see how one can read the sensors' registers.
  That part is in:
],
ru: [
  Основной источник информации о LSM303AGR --- его
  #link(url_lsm303)[даташит].
  Прочитайте его, чтобы понять, как читать регистры датчиков. Эта часть
  находится здесь:
])

#quote(block: true)[
#tr(
en: [
  Section 6.1.1 I2C Operation - Page 38 - LSM303AGR Data Sheet
],
ru: [
  Раздел 6.1.1 «I2C Operation» --- стр. 38 --- даташит LSM303AGR
])
]

#tr(
en: [
  The other part of the documentation relevant to this book is the
  description of the registers. That part is in:
],
ru: [
  Другая часть документации, важная для этой книги, --- описание
  регистров. Она находится здесь:
])

#quote(block: true)[
#tr(
en: [
  Section 8 Register description - Page 46 - LSM303AGR Data Sheet
],
ru: [
  Раздел 8 «Register description» --- стр. 46 --- даташит LSM303AGR
])
]
