#import "../../config.typ": *

#h1((
  en: [Spooky action at a distance],
  ru: [Жуткое действие на расстоянии],
), offset: whole)

#tr(
en: [
  `OUT` is not the only register that can control the pins of port `P0`.
  The `OUTSET` register also lets you change the value of the pins, as can
  `OUTCLR`. However, `OUTSET` and `OUTCLR` don't let you retrieve the
  current output status of port `P0`.
],
ru: [
  `OUT` --- не единственный регистр, который управляет выводами порта
  `P0`. Регистр `OUTSET` тоже позволяет менять значения выводов, как и
  `OUTCLR`. Однако `OUTSET` и `OUTCLR` не позволяют узнать текущее
  состояние выходов порта `P0`.
])

#let url_nrf52_ps = "https://docs-be.nordicsemi.com/bundle/ps_nrf52833/attach/nRF52833_PS_v1.7.pdf"
#tr(
en: [
  `OUTSET` is documented in the #link(url_nrf52_ps)[Product Specification]:
],
ru: [
  Регистр `OUTSET` описан в #link(url_nrf52_ps)[спецификации продукта]:
])

#quote(block: true)[
#tr(
en: [
  Subsection 6.8.2.2. OUTSET - Page 145
],
ru: [
  Подраздел 6.8.2.2. «OUTSET» --- стр. 145
])
]

#tr(
en: [
  Let's look at below program. The key to this program is `fn print_out`.
  This function prints the current value in `OUT` to the `RTT` console
  (`examples/spooky.rs`):
],
ru: [
  Посмотрим на программу ниже. Ключевая её часть --- `fn print_out`. Эта
  функция выводит текущее значение `OUT` в консоль `RTT`
  (`examples/spooky.rs`):
])

#insert-code(read("examples/spooky.rs"))

#tr(
en: [
  You'll see this if you run this program:
],
ru: [
  Если запустить эту программу, увидите следующее:
])


```console
$ cargo embed
# cargo-embed's console
(..)
15:13:24.055: P0.OUT = 0x000000
15:13:24.055: P0.OUT = 0x200000
15:13:24.055: P0.OUT = 0x280000
15:13:24.055: P0.OUT = 0x080000
15:13:24.055: P0.OUT = 0x000000
```

#tr(
en: [
  Side effects! Although we are reading the same address multiple times
  without actually modifying it, we still see its value change every time
  `OUTSET` or `OUTCLR` is written to.
],
ru: [
  Побочные эффекты! Хотя мы многократно читаем один и тот же адрес и не
  меняем его сами, значение меняется каждый раз, когда производится запись
  в `OUTSET` или `OUTCLR`.
])
