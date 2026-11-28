#import "../../config.typ": *

#h1((
  en: [Meet your hardware],
  ru: [Знакомство с оборудованием],
))

#tr(
en: [
  Let's get familiar with the hardware we'll be working with.
],
ru: [
  Познакомимся с оборудованием, с которым будем работать.
])

= micro:bit

#let (src, alt) = ("../assets/microbit-v2.jpg", "micro:bit")
#if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
  )
} else {
  figure(
    image(src),
    caption: alt,
  )
}

#let wiki_microcontroller = "https://en.wikipedia.org/wiki/Microcontroller"
#let wiki_magnetometer = "https://en.wikipedia.org/wiki/Magnetometer"
#let wiki_accelerometer = "https://en.wikipedia.org/wiki/Accelerometer"
#tr(
en: [
  Here are some of the many components on the board:
  - A #link(wiki_microcontroller)[microcontroller].
  - A number of LEDs, most notably the LED matrix on the back
  - Two user buttons as well as a reset button (the one next to the USB
    port).
  - One USB port.
  - A sensor that is both a
    #link(wiki_magnetometer)[magnetometer] and
    an #link(wiki_accelerometer)[accelerometer]
],
ru: [
  Вот некоторые из многочисленных компонентов платы:
  - #link(wiki_microcontroller)[Микроконтроллер].
  - Несколько светодиодов (LED), самый заметный из которых --- матрица
    светодиодов на обратной стороне.
  - Две пользовательские кнопки и кнопка сброса (та, что рядом с
    USB-разъёмом).
  - Один USB-разъём.
  - Датчик, который одновременно является
    #link(wiki_magnetometer)[магнитометром] и
    #link(wiki_accelerometer)[акселерометром].
])

#tr(
en: [
  Of these components, the most important is the microcontroller
  (sometimes shortened to "MCU" for "microcontroller unit"), which is the
  bigger of the two black squares sitting on the side of the board with
  the USB port. The MCU is what runs your code. You might sometimes read
  about "programming a board", when in reality what we are doing is
  programming the MCU that is installed on the board.
],
ru: [
  Из всех этих компонентов важнее всего микроконтроллер (его иногда
  сокращают до «MCU» от «microcontroller unit»), который является большим
  из двух чёрных квадратов на стороне платы с USB-разъёмом. MCU выполняет
  ваш код. Иногда можно встретить выражение «программирование платы», хотя
  на самом деле мы программируем MCU, установленный на плате.
])

#let url_board = "https://tech.microbit.org/hardware/"
#tr(
en: [
  If you happen to be interested in a more detailed description of the
  board you can checkout the #link(url_board)[micro:bit website].
],
ru: [
  Если вас интересует более подробное описание платы, загляните на
  #link(url_board)[сайт micro:bit].
])

#tr(
en: [
  Since the MCU is so important, let's take a closer look at the one
  sitting on our board.
],
ru: [
  Раз MCU так важен, давайте внимательнее посмотрим на тот, что установлен
  на нашей плате.
])
