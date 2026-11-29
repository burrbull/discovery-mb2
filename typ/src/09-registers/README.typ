#import "../../config.typ": *

#h1((
  en: [Registers],
  ru: [Регистры],
))
<registers>

#tr(
en: [
  This chapter is a technical deep-dive. You can safely
  #link(<serial-port>)[skip it] for now and come back to
  it later if you like. That said, there's a lot of good stuff in here, so
  I'd recommend you dive in.
],
ru: [
  Эта глава --- технический разбор. Её можно пока
  #link(<serial-port>)[пропустить] и вернуться к ней
  позже, если захотите. Впрочем, здесь много полезного, поэтому рекомендую
  погрузиться.
])

#divider()

en: [
  It's time to explore what calling `display_pins.row1.set_high()` or
  `button_a_pin.is_high()` does under the hood.
],
ru: [
  Пора разобраться, что на самом деле происходит при вызове
  `display_pins.row1.set_high()` или `button_a_pin.is_high()`.
])

#tr(
en: [
  In a nutshell, calling `display_pins.row1.set_high()` just writes to
  some special memory regions. Go into the `09-registers` directory and
  let's run the starter code statement by statement (`src/main.rs`).
],
ru: [
  Если коротко, вызов `display_pins.row1.set_high()` просто записывает
  значения в особые области памяти. Перейдите в каталог `09-registers` и
  пройдём стартовый код (`src/main.rs`) оператор за оператором.
])

#insert-code(read("src/main.rs"))

#tr(
en: [
  What's this magic?
],
ru: [
  Что здесь за магия?
])

#tr(
en: [
  The address `0x50000504` points to a _register_. A register is a
  special region of memory that controls a _peripheral_. A peripheral
  is a piece of electronics that sits right next to the processor within
  the microcontroller package and provides the processor with extra
  functionality. After all, the processor, on its own, can only do math
  and logic.
],
ru: [
  Адрес `0x50000504` указывает на _регистр_. Регистр --- это особая
  область памяти, которая управляет _периферией_. Периферия --- это
  электронный блок, расположенный рядом с процессором внутри корпуса
  микроконтроллера, который добавляет процессору дополнительные
  возможности. Ведь сам по себе процессор умеет только считать и выполнять
  логические операции.
])

#tr(
en: [
  This particular register controls General Purpose Input/Output (GPIO)
  _pins_ (GPIO _is_ a peripheral) and can be used to
  _drive_ each of those pins _low_ or _high_.
],
ru: [
  Этот конкретный регистр управляет выводами (_pins_) GPIO ---
  универсального ввода-вывода (GPIO _является_ периферией) --- и
  может использоваться, чтобы _выставлять_ каждый из этих выводов в
  _низкий_ или _высокий_ уровень.
])

#tr(
en: [
  (On the nRF52833 there are more than 32 GPIOs, yet the CPU is 32-bit.
  Thus, the GPIO pins are organized in two groups "P0" and "P1", with a
  set of registers for reading, writing and configuring each group. The
  address above is the address of the output register for the P0 pins.)
],
ru: [
  (В nRF52833 больше 32 GPIO, но процессор 32-битный. Поэтому выводы GPIO
  разбиты на две группы, «P0» и «P1», с набором регистров для чтения,
  записи и настройки каждой группы. Адрес выше --- это адрес выходного
  регистра для выводов P0.)
])

= #tr(
  en: [An aside: LEDs, digital outputs and voltage levels],
  ru: [Отступление: светодиоды, цифровые выходы и уровни напряжения],
)

#tr(
en: [
  Drive? Pin? Low? High?
],
ru: [
  Выставлять? Вывод? Низкий? Высокий?
])

#tr(
en: [
  A pin is a electrical contact. Our microcontroller has several of them
  and some of them are connected to Light Emitting Diodes (LEDs). An LED
  will emit light when voltage is applied to it. As the name implies, an
  LED also acts as a "diode". A diode will only let electricity flow in
  one direction. Hook an LED up "forwards" and light comes out. Hook it up
  "backwards" and nothing happens.
],
ru: [
  Вывод --- это электрический контакт. У нашего микроконтроллера их
  несколько, и некоторые из них подключены к светодиодам (Light Emitting
  Diode, LED). Светодиод излучает свет, когда на него подано напряжение.
  Как следует из названия, светодиод также работает как «диод»: он
  пропускает электрический ток только в одном направлении. Подключите
  светодиод «в прямом направлении» --- и он светится. Подключите «в
  обратном» --- ничего не произойдёт.
])

#let (src, alt) = (
  "../assets/LED_circuit.svg",
  ts(
    en: "LED circuit",
    ru: "Схема светодиода",
  )
)
#link("https://commons.wikimedia.org/wiki/File:LED_circuit.svg", if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
    height: 180,
    class: "white_bg",
  )
} else {
    figure(
      image(
        src,
        height: 10.2em,
      ),
      caption: alt,
    )
})

#tr(
en: [
  Luckily for us, the microcontroller's pins are connected such that we
  can drive the LEDs the right way round. All that we have to do is apply
  enough voltage across the pins to turn the LED on. The pins attached to
  the LEDs are normally configured as _digital outputs_ and can
  output two different voltage levels: "low", 0 Volts, or "high", 3 Volts.
  A "high" (voltage) level will turn the LED on whereas a "low" (voltage)
  level will turn it off.
],
ru: [
  К счастью, выводы микроконтроллера подключены так, что светодиоды можно
  включать правильной стороной. Нужно лишь подать на выводы достаточное
  напряжение, чтобы зажечь светодиод. Выводы, к которым подключены
  светодиоды, обычно настраивают как _цифровые выходы_: они могут
  выдавать два уровня напряжения --- «низкий», 0 В, или «высокий», 3 В.
  Высокий уровень зажигает светодиод, а низкий --- гасит.
])

#tr(
en: [
  These "low" and "high" states map directly to the concept of digital
  logic. "low" is `0` or `false` and "high" is `1` or `true`. This is why
  this pin configuration is known as digital output.
],
ru: [
  Эти состояния «низкий» и «высокий» напрямую соответствуют понятиям
  цифровой логики: «низкий» --- это `0` или `false`, а «высокий» --- `1`
  или `true`. Поэтому такая конфигурация вывода и называется цифровым
  выходом.
])

#tr(
en: [
  The opposite of a digital output is a digital input. In the same way
  that a digital output can be either `0` or `1`, a digital input can be
  either `0` or `1`. The difference is that digital outputs can drive a
  voltages, but digital inputs _read_ a voltage. When the
  microcontroller reads a voltage level above a high threshold, it will
  interpret that as a `1` and when it reads a voltage level below a low
  threshold, it will interpret that as a `0`.
],
ru: [
  Противоположность цифровому выходу --- цифровой вход. Так же как
  цифровой выход может быть `0` или `1`, цифровой вход тоже может быть `0`
  или `1`. Разница в том, что цифровые выходы _задают_ напряжение, а
  цифровые входы _считывают_ его. Когда микроконтроллер считывает
  уровень напряжения выше порога высокого уровня, он интерпретирует его
  как `1`, а когда уровень ниже порога низкого уровня --- как `0`.
])

#divider()

#tr(
en: [
  OK. But how can one find out what this register does? Time to RTRM (Read
  the Reference Manual)!
],
ru: [
  Хорошо. Но как узнать, что делает этот регистр? Пора обратиться к RTRM
  (Read The Reference Manual, «прочитай справочное руководство»)!
])
