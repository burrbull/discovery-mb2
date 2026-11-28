#import "../../config.typ": *

#h1((
  en: [Inputs and Polling],
  ru: [Входы и опрос],
))

#tr(
en: [
  In earlier chapters, we've explored GPIO pins primarily as
  outputs---driving LEDs on and off. However, GPIO pins can also be
  configured as inputs, allowing your program to read signals from the
  physical world, like button presses or switch toggles. In this chapter,
  we'll learn how to read these input signals and do something useful with
  them.
],
ru: [
  В предыдущих главах мы в основном использовали выводы GPIO как выходы:
  включали и выключали светодиоды. Однако выводы GPIO можно настроить и
  как входы: тогда программа сможет считывать сигналы из внешнего мира,
  например нажатия кнопок или переключение тумблеров. В этой главе мы
  научимся считывать такие входные сигналы и делать с ними что-нибудь
  полезное.
])

= #tr(
  en: [Reading Button State],
  ru: [Чтение состояния кнопок],
)

#let url_pinmap = "https://tech.microbit.org/hardware/schematic/#v2-pinmap"
#tr(
en: [
  The micro:bit v2 has two physical buttons, Button A and Button B,
  connected to GPIO pins configured as inputs. Specifically, Button A is
  connected to pin P0.14, and Button B to pin P0.23. (You can verify this
  from the official
  #link(url_pinmap)[pinmap table].)
],
ru: [
  На micro:bit v2 есть две физические кнопки, Button A и Button B,
  подключённые к выводам GPIO, настроенным как входы. Точнее, Button A
  подключена к выводу P0.14, а Button B --- к выводу P0.23. (Это можно
  проверить по официальной #link(url_pinmap)[таблице выводов].)
])

#tr(
en: [
  Reading the state of a GPIO input involves checking whether the voltage
  level at the pin is high (3.3V, logic level 1) or low (0V, logic level
  0). Each button on the micro:bit is connected to a pin. When the button
  is _not_ pressed, that pin is held high; when the button is
  pressed, the pin is held low.
],
ru: [
  Чтение состояния входа GPIO сводится к проверке того, высокий ли уровень
  напряжения на выводе (3,3 В, логическая единица) или низкий (0 В,
  логический ноль). Каждая кнопка micro:bit подключена к выводу. Когда
  кнопка _не_ нажата, вывод удерживается в высоком уровне; когда
  кнопка нажата, вывод удерживается в низком.
])

#tr(
en: [
  Let's now apply this knowledge to reading the state of Button A by
  checking if the button is "low" (pressed).
],
ru: [
  Теперь применим эти знания, чтобы считать состояние Button A: проверим,
  находится ли она в «низком» уровне (то есть нажата).
])

#insert-code(read("examples/button-a-bsp.rs"))

#tr(
en: [
  We spin looking at the button state, and report anytime that state
  changes.
],
ru: [
  Мы в цикле смотрим на состояние кнопки и сообщаем каждый раз, когда оно
  меняется.
])
