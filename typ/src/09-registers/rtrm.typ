#import "../../config.typ": *

#h1((
  en: [RTRM: Reading The Reference Manual],
  ru: [RTRM: читаем справочное руководство],
), offset: whole)

#tr(
en: [
  We have previously seen the GPIO pins on the nRF52833. On this chip (and
  on many others) the GPIO pins are grouped into _ports_. There are
  two ports, Port 0 and Port 1, abbreviated to `P0` and `P1` respectively.
  The pins within each port are named with numbers starting from 0. Port 0
  has 32 pins, named `P0.00` to `P0.31`, and Port 1 has 10 pins, named
  `P1.00` to `P1.09`.
],
ru: [
  Мы уже встречались с выводами GPIO на nRF52833. В этом чипе (как и во
  многих других) выводы GPIO сгруппированы в _порты_. Есть два порта,
  Port 0 и Port 1, их сокращённо обозначают `P0` и `P1`. Выводы внутри
  каждого порта нумеруются с нуля. В порту 0 есть 32 вывода, от `P0.00` до
  `P0.31`, а в порту 1 --- 10 выводов, от `P1.00` до `P1.09`.
])

#let url_pinmap = "https://tech.microbit.org/hardware/schematic/#v2-pinmap"
#tr(
en: [
  The first thing we have to remember out is which pin is connected to
  which LED. We previously did this by tracing the schematic. That turns
  out to be hard mode: the required information is in the MB2
  #link(url_pinmap)[pinmap table].
],
ru: [
  Первое, что нужно узнать, --- какой вывод к какому светодиоду подключён.
  Раньше мы делали это, прослеживая схему. Но это сложный путь: нужная
  информация есть в #link(url_pinmap)[таблице выводов] MB2.
])

#tr(
en: [
  The table says:
  - `ROW1`, the top LED row, is connected to the pin `P0.21`.
    `P0.21` is the short form of: Pin 21 on Port 0.
  - `ROW5`, the bottom LED row, is connected to the pin `P0.19`.
],
ru: [
  В таблице сказано:
  - `ROW1`, верхний ряд светодиодов, подключён к выводу `P0.21`.
    `P0.21` --- это сокращение от «вывод 21 на порту 0».
  - `ROW5`, нижний ряд светодиодов, подключён к выводу `P0.19`.
])

#tr(
en: [
  Up to this point, we know that we want to change the state of the pins
  `P0.21` and `P0.19` to turn the top and bottom rows on and off. These
  pins are part of Port 0 so we'll use the `P0` peripheral to set them up.
],
ru: [
  Итак, мы знаем, что нужно менять состояние выводов `P0.21` и `P0.19`,
  чтобы включать и выключать верхний и нижний ряды. Эти выводы относятся к
  порту 0, поэтому для их настройки используем периферию `P0`.
])

#let url_nrf52_ps = "https://docs-be.nordicsemi.com/bundle/ps_nrf52833/attach/nRF52833_PS_v1.7.pdf"
#tr(
en: [
  Each peripheral has a register _block_ associated with it. A
  register block is a collection of registers allocated in contiguous
  memory. The address at which the register block starts is known as its
  base address. We need to figure out what's the base address of the `P0`
  peripheral. That information is in the following section of the
  microcontroller #link(url_nrf52_ps)[Product Specification]:
],
ru: [
  С каждой периферией связан _блок регистров_. Блок регистров --- это
  набор регистров, расположенных в непрерывной области памяти. Адрес, с
  которого начинается блок регистров, называется базовым адресом. Нам
  нужно узнать базовый адрес периферии `P0`.
  Эта информация есть в следующем разделе
  #link(url_nrf52_ps)[спецификации продукта] микроконтроллера:
])

#quote(block: true)[
#tr(
en: [
  Section 4.2.4 Instantiation - Page 22
],
ru: [
  Раздел 4.2.4 «Instantiation» --- стр. 22
])
]

#tr(
en: [
  The table says that base address of the `P0` register block is
  `0x5000_0000`.
],
ru: [
  В таблице сказано, что базовый адрес блока регистров `P0` ---
  `0x5000_0000`.
])

#tr(
en: [
  Each peripheral also has its own section in the documentation. Each of
  these sections ends with a table of the registers that the peripheral's
  register block contains. For the `GPIO` family of peripheral, that table
  is in:
],
ru: [
  У каждой периферии есть собственный раздел в документации. Каждый такой
  раздел заканчивается таблицей регистров, которые входят в блок регистров
  периферии. Для семейства периферии `GPIO` эта таблица находится в:
])

#quote(block: true)[
#tr(
en: [
  Section 6.8.2 Registers - Page 144
],
ru: [
  Раздел 6.8.2 «Registers» --- стр. 144
])
]

#tr(
en: [
  `OUT` is the register which we will be using to set/reset. Its offset
  value is `0x504` from the base address of the `P0`. We can look up `OUT`
  in the #link(url_nrf52_ps)[Product Specification].
],
ru: [
  `OUT` --- это регистр, который мы будем использовать для установки и
  сброса. Его смещение от базового адреса `P0` равно `0x504`. Регистр
  `OUT` можно найти в #link(url_nrf52_ps)[спецификации продукта].
])

#tr(
en: [
  That register is specified right under the `GPIO` registers table:
],
ru: [
  Описание этого регистра находится сразу под таблицей регистров GPIO:
])

#quote(block: true)[
#tr(
en: [
  Subsection 6.8.2.1 OUT - Page 145
],
ru: [
  Подраздел 6.8.2.1 «OUT» --- стр. 145
])
]

#tr(
en: [
  Anyway, `0x5000_0000` + `0x504` = `0x50000504`. That looks familiar!
  Finally!
],
ru: [
  Итак, `0x5000_0000` + `0x504` = `0x50000504`. Знакомый адрес!
  Наконец-то!
])

#tr(
en: [
  This is the register we were writing to. The documentation says some
  interesting things. First, this register can both be written to and read
  from. Next, the register is a 32-bit piece of memory, and each bit
  represents the state of the corresponding pin. That means that bit 19
  matches pin 19, for instance. Setting the bit to 1 will enable the pin
  output, and setting it to 0 will reset it. Furthermore, we can see that
  all pin outputs are disabled by default, as the reset value of all bits
  is 0.
],
ru: [
  Это тот самый регистр, в который мы писали. Документация сообщает
  кое-что интересное. Во-первых, в этот регистр можно и записывать, и
  читать из него. Во-вторых, регистр --- это 32-битная область памяти, и
  каждый бит отражает состояние соответствующего вывода: например, бит 19
  соответствует выводу 19. Установка бита в 1 включает выход
  соответствующего вывода, а установка в 0 --- выключает его. Кроме того,
  видно, что по умолчанию все выходы отключены, так как значение всех
  битов после сброса --- 0.
])

#tr(
en: [
  We'll use GDB's `examine` command: `x`. Depending on the configuration
  of your GDB server, GDB will refuse to read memory that isn't specified.
  You can disable this behaviour by running:
],
ru: [
  Мы будем использовать команду GDB `examine`: `x`. В зависимости от
  настроек GDB-сервера GDB может отказаться читать память, которая не
  описана. Это поведение можно отключить так:
])

```
set mem inaccessible-by-default off
```

#tr(
en: [
  So here we go. First turn off the `inaccessible-by-default` flag, then
  set a couple of breakpoints, reset the device and halt.
],
ru: [
  Итак, начнём. Сначала отключим флаг `inaccessible-by-default`, затем
  поставим несколько точек останова, сбросим устройство и остановим его.
])

```
(gdb) set mem inaccessible-by-default off
(gdb) break 16
Breakpoint 1 at 0x172: file src/07-registers/src/main.rs, line 16.
Note: automatically using hardware breakpoints for read-only addresses.
(gdb) break 19
Breakpoint 2 at 0x17c: file src/07-registers/src/main.rs, line 19.
(gdb) break 22
Breakpoint 3 at 0x184: file src/07-registers/src/main.rs, line 22.
(gdb) break 25
Breakpoint 4 at 0x18c: file src/07-registers/src/main.rs, line 25.
(gdb) monitor reset halt
Resetting and halting target
Target halted
```

#tr(
en: [
  All right. Let's continue until the first breakpoint, right before line
  16, and print the contents of the register at address `0x50000504`.
],
ru: [
  Хорошо. Продолжим до первой точки останова, прямо перед строкой 16, и
  выведем содержимое регистра по адресу `0x50000504`.
])

```
(gdb) c
Continuing.

Breakpoint 1, registers::__cortex_m_rt_main () at src/07-registers/src/main.rs:16
16              *(PORT_P0_OUT as *mut u32) |= 1 << 21;
(gdb) x 0x50000504
0x50000504:     0x00000000
```

#tr(
en: [
  Ok, we see that the register's value is `0x00000000` or `0` at this
  point. This corresponds with the data in the
  #link(url_nrf52_ps)[Product Specification],
  which says that `0` is the 'reset value' of this register. That means
  that once the MCU resets, the register will have `0` as its value.
],
ru: [
  Итак, на этом этапе значение регистра --- `0x00000000`, то есть `0`. Это
  совпадает с данными #link(url_nrf52_ps)[спецификации продукта],
  где сказано, что `0` --- «значение после сброса» (reset value) этого
  регистра. Значит, после сброса MCU в регистре будет `0`.
])

#tr(
en: [
  Let's go on. This line consists of multiple instructions (reading,
  bitwise ORing and writing), so we need to instruct the debugger to
  continue execution more than once, until we hit the next breakpoint.
],
ru: [
  Продолжим. Эта строка состоит из нескольких инструкций (чтение,
  побитовое ИЛИ и запись), поэтому нужно несколько раз давать отладчику
  команду продолжить выполнение, пока не дойдём до следующей точки
  останова.
])

```
(gdb) c
Continuing.

Program received signal SIGINT, Interrupt.
0x00000174 in registers::__cortex_m_rt_main () at src/07-registers/src/main.rs:16
16              *(PORT_P0_OUT as *mut u32) |= 1 << 21;
(gdb) c
Continuing.

Breakpoint 2, registers::__cortex_m_rt_main () at src/07-registers/src/main.rs:19
19              *(PORT_P0_OUT as *mut u32) |= 1 << 19;
```

#tr(
en: [
  We've stopped right before line 19, meaning that line 16 is fully
  executed at this point. Let's have a look at the `OUT` register's
  contents again:
],
ru: [
  Мы остановились прямо перед строкой 19, значит, строка 16 полностью
  выполнена. Посмотрим содержимое регистра `OUT` ещё раз:
])

```
(gdb) x 0x50000504
0x50000504:     0x00200000
```

#tr(
en: [
  The value of the `OUT` register is `0x00200000` at this point, which is
  `2097152` in decimal, or `2^21`. That means that bit 21 is set to 1, and
  the rest of the bits are set to 0. That corresponds to the code on line
  16, which writes `1 << 21`, or a 1 shifted left 21 positions, bitwise
  ORed with `OUT`s current value (which was 0), to the `OUT` register.
],
ru: [
  Значение регистра `OUT` на этом этапе --- `0x00200000`, то есть
  `2097152` в десятичной записи, или `2^21`. Значит, бит 21 установлен в
  1, а остальные --- в 0. Это соответствует строке 16, где в регистр `OUT`
  записывается `1 << 21`, то есть единица, сдвинутая влево на 21 позицию,
  объединённая побитовым ИЛИ с текущим значением `OUT` (которое было 0).
])

#tr(
en: [
  Writing `1 << 21` (`OUT[21]= 1`) to `OUT` sets `P0.21` _high_. That
  turns the top LED row _on_. Check that the top row is now indeed
  lit up.
],
ru: [
  Запись `1 << 21` (`OUT[21] = 1`) в `OUT` выставляет `P0.21` в
  _высокий_ уровень. Это включает верхний ряд светодиодов.
  Проверьте, что верхний ряд действительно горит.
])

```
(gdb) c
Continuing.
```

#tr(
en: [
  Yeah, I was gonna say that. Now, hit 'c' another time to continue
  execution up to the next breakpoint and print its value.
],
ru: [
  Да, я как раз собирался это сказать. Теперь нажмите `c` ещё раз, чтобы
  продолжить выполнение до следующей точки останова, и выведите её
  значение.
])

```
Program received signal SIGINT, Interrupt.
0x0000017e in registers::__cortex_m_rt_main () at src/07-registers/src/main.rs:19
19              *(PORT_P0_OUT as *mut u32) |= 1 << 19;
(gdb) c
Continuing.

Breakpoint 3, registers::__cortex_m_rt_main () at src/07-registers/src/main.rs:22
22              *(PORT_P0_OUT as *mut u32) &= !(1 << 21);
(gdb) x 0x50000504
0x50000504:     0x00280000
```

#tr(
en: [
  On line 19, we've set bit 19 of `OUT` to 1, keeping bit 21 as is. The
  result is `0x00280000`, which is `2621440` in decimal, or `2^19 + 2^21`,
  meaning that both bit 19 and bit 21 are set to 1.
],
ru: [
  В строке 19 мы установили бит 19 регистра `OUT` в 1, оставив бит 21 без
  изменений. Результат --- `0x00280000`, то есть `2621440` в десятичной
  записи, или `2^19 + 2^21`: значит, оба бита, 19 и 21, установлены в 1.
])

#tr(
en: [
  Writing `1 << 19` (`OUT[19]= 1`) to `OUT` sets `P0.19` _high_.
  That turns the bottom LED row _on_.
  As such, the bottom row should now be lit up.
],
ru: [
  Запись `1 << 19` (`OUT[19] = 1`) в `OUT` выставляет `P0.19` в
  _высокий_ уровень. Это включает нижний ряд светодиодов.
  Значит, нижний ряд должен гореть.
])

#tr(
en: [
  The following lines turn the rows off again. First the top row, then the
  bottom row. This time, we're doing a bitwise AND operation, combined
  with a bitwise NOT. We calculate `!(1 << 21)`, which is all bits set to
  1, except for bit 21. Next, we bitwise AND that with the current value
  of `OUT`, ensuring that only bit 21 is set to 0, keeping the value of
  the other bits intact.
],
ru: [
  Следующие строки снова выключают ряды: сначала верхний, затем нижний. На
  этот раз используется побитовое И в сочетании с побитовым НЕ. Мы
  вычисляем `!(1 << 21)`: все биты равны 1, кроме бита 21. Затем применяем
  побитовое И с текущим значением `OUT`, так что только бит 21 становится
  0, а остальные биты сохраняются.
])

#tr(
en: [
  Continue execution and check that the reported values of the `OUT`
  register matches what you expect. You can press `CTRL+C` to pause
  execution once the device enters the endless loop at the end of the
  `main` function.
],
ru: [
  Продолжайте выполнение и проверьте, что значения регистра `OUT`
  совпадают с вашими ожиданиями. Когда устройство попадёт в бесконечный
  цикл в конце функции `main`, можно нажать `CTRL+C`, чтобы приостановить
  выполнение.
])

```
(gdb) c
Continuing.

Program received signal SIGINT, Interrupt.
0x00000186 in registers::__cortex_m_rt_main () at src/07-registers/src/main.rs:22
22              *(PORT_P0_OUT as *mut u32) &= !(1 << 21);
(gdb) c
Continuing.

Breakpoint 4, registers::__cortex_m_rt_main () at src/07-registers/src/main.rs:25
25              *(PORT_P0_OUT as *mut u32) &= !(1 << 19);
(gdb) x 0x50000504
0x50000504:     0x00080000
(gdb) c
Continuing.

Program received signal SIGINT, Interrupt.
0x0000018e in registers::__cortex_m_rt_main () at src/07-registers/src/main.rs:25
25              *(PORT_P0_OUT as *mut u32) &= !(1 << 19);
(gdb) c
Continuing.
^C
Program received signal SIGINT, Interrupt.
0x00000196 in registers::__cortex_m_rt_main () at src/07-registers/src/main.rs:28
28          loop {}
(gdb) x 0x50000504
0x50000504:     0x00000000
```

#tr(
en: [
  And at this points all LEDs should be turned off again!
],
ru: [
  И вот теперь все светодиоды должны снова погаснуть!
])
