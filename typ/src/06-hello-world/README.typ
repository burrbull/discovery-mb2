#import "../../config.typ": *

#h1((
  en: [Hello World],
  ru: [Привет, мир!],
))
<hello-world>

#tr(
en: [
  In the last section, you wrote a sort of "Hello World" program. But for
  embedded programmers, the "real Hello World" is to blink an LED --- any
  LED --- on and off once per second. A program that does this is commonly
  known as a "blinky".
],
ru: [
  В предыдущем разделе вы написали нечто вроде программы «Hello World». Но
  для программистов встраиваемых систем «настоящий Hello World» --- это
  заставить светодиод (любой) включаться и выключаться раз в секунду.
  Такую программу обычно называют «blinky» (мигалка).
])

#tr(
en: [
  Why blinky? Because this shows that you have enough control of the board
  you're working with to perform this simple task. You can get a program
  loaded onto the machine and running, you can find and turn on the
  appropriate pin on the MCU, you can delay for a fixed amount of time.
  Once you have this much control, other tasks become much more
  straightforward.
],
ru: [
  Зачем мигалка? Потому что она показывает, что вы достаточно
  контролируете плату, чтобы выполнить эту простую задачу. Вы можете
  загрузить программу на устройство и запустить её, найти нужный вывод на
  MCU и включить его, сделать паузу на фиксированное время. Когда вы
  контролируете плату на таком уровне, остальные задачи становятся гораздо
  проще.
])

#tr(
en: [
  In previous chapters, you found out several ways to load a program onto
  your MB2. Now it's just a question of which pin you turn on and off, and
  how you delay between these actions.
],
ru: [
  В предыдущих главах вы узнали несколько способов загрузить программу на
  MB2. Теперь остаётся вопрос: какой вывод включать и выключать и как
  делать паузы между этими действиями.
])

#let url_schematic = "https://github.com/microbit-foundation/microbit-v2-hardware/blob/main/V2.21/MicroBit_V2.2.1_nRF52820%20schematic.PDF"
#tr(
en: [
  Let's start by finding out how to work with the needed pins.
  There's a path you can follow for this if you know how to read electronic
  circuit "schematic" diagrams.
  You can find the #link(url_schematic)[MB2 schematic],
  find an LED on that schematic that you want to turn on and off, and find
  what GPIO pins on the nRF52833 are attached to that LED. (The MB2 is a
  bit unusual in this regard: usually an LED is attached to just one pin
  that turns it on or off. The LED "display" on the MB2 is hooked up in a
  more complicated way to allow turning on and off combinations of LEDs at
  once: a feature that we will be using shortly.)
],
ru: [
  Начнём с того, как работать с нужными выводами. Один из способов ---
  прочитать электрическую схему («schematic»), если вы умеете это делать.
  Найдите #link(url_schematic)[схему MB2],
  выберите на ней светодиод, который хотите включать и выключать, и
  определите, к каким GPIO-выводам nRF52833 он подключён. (В этом
  отношении MB2 немного необычен: обычно светодиод подключён к одному
  выводу, который его включает или выключает. Светодиодный «дисплей» MB2
  устроен сложнее: он позволяет включать и выключать сразу комбинации
  светодиодов, и этой возможностью мы скоро воспользуемся.)
])

#tr(
en: [
  We will work with the LED in the upper-left corner of the MB2 display.
  Tracing the `ROW1` and `COL1` wires this LED is connected to, we can see
  that they go to pins on the nRF52833 labeled `AC17`/`P0.21` and
  `B11`/`AIN4`/`P0.28`. Digging further through the documentation we find
  that `AC17` and `B11` are the row and column indices of the physical
  pins (solder balls, really) on the bottom of the chip --- useless to us.
  `AIN4` just means that this pin can act as an "Analog Input", which is
  also currently useless to us. (It will come into play later.)
],
ru: [
  Мы будем работать со светодиодом в верхнем левом углу дисплея MB2.
  Проследив провода `ROW1` и `COL1`, к которым подключён этот светодиод,
  видим, что они идут к выводам nRF52833 с обозначениями `AC17`/`P0.21` и
  `B11`/`AIN4`/`P0.28`. Если копнуть документацию глубже, выясняется, что
  `AC17` и `B11` --- это координаты физических выводов (точнее, шариков
  припоя) на нижней стороне чипа; нам они не нужны. `AIN4` означает, что
  этот вывод может работать как «аналоговый вход» (Analog Input), но
  сейчас это тоже нам не важно. (Это пригодится позже.)
])

#tr(
en: [
  This leaves `P0.21` and `P0.28`. These labels correspond to bits in the
  memory of the nRF52833 that can be turned on and off to get the LED to
  light up. Because electronics reasons, if pin `P0.21` is turned on (thus
  outputting 3.3V) and pin `P0.28` is turned off (thus accepting voltage)
  the LED will light up.
],
ru: [
  Остаются `P0.21` и `P0.28`. Эти обозначения соответствуют битам в памяти
  nRF52833, которые можно включать и выключать, чтобы зажечь светодиод.
  Из-за законов электроники, если вывод `P0.21` включён (то есть выдаёт
  3,3 В), а вывод `P0.28` выключен (то есть принимает напряжение),
  светодиод загорится.
])

#tr(
en: [
  But what do we do in software to cause this to occur? We will work at
  the level of the `nrf52833-hal` crate. The Hardware Abstraction Layer
  (HAL) is a chunk of software designed to make a particular
  microcontroller easier to work with. As can be seen from the name, we
  have one for the microcontroller on the MB2. It happens to contain
  everything needed to turn our target LED on.
],
ru: [
  Но что делать в программе, чтобы это произошло? Будем работать на уровне
  крейта `nrf52833-hal`. Hardware Abstraction Layer (HAL) --- это
  программный слой, призванный упростить работу с конкретным
  микроконтроллером. Как видно из названия, у нас есть HAL для
  микроконтроллера MB2. В нём есть всё необходимое, чтобы включить нужный
  светодиод.
])

#tr(
en: [
  Take a look at `examples/light-up.rs` in this chapter's directory, and
  then try running it. You could use something fancy like before, but we
  have it set up so that
],
ru: [
  Посмотрите `examples/light-up.rs` в каталоге этой главы и попробуйте его
  запустить. Можно воспользоваться чем-то более продвинутым, как раньше,
  но мы настроили всё так, что
])

```
cargo run --example light-up
```

#tr(
en: [
  will load and run your program. That one LED should now be brightly lit!
],
ru: [
  загрузит и запустит вашу программу. Тот самый светодиод должен ярко
  загореться!
])

#insert-code(read("examples/light-up.rs"))

#tr(
en: [
  Note that we access the Peripheral Access Crate (PAC) for this chip
  through our HAL crate. There's a complicated dance needed to get access
  to our pins. Finally, since we can just initialize the pins to the right
  levels, we don't need to set them. Wiggling the pins is a topic for the
  next section.
],
ru: [
  Обратите внимание, что к PAC этого чипа мы обращаемся через наш
  HAL-крейт. Чтобы получить доступ к выводам, нужна довольно сложная
  процедура. Наконец, поскольку можно сразу задать выводам нужные уровни
  при инициализации, их не нужно переключать отдельно. Переключение
  выводов --- тема следующего раздела.
])
