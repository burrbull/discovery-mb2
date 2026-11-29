#import "../../config.typ": *

#h1((
  en: [Waiting for an interrupt],
  ru: [Ожидание прерывания],
), offset: whole)

#tr(
en: [
  You may have wondered why we have been using `asm::wfi()` (wait for
  instruction) in our main loop instead of something like `asm::nop()`.
],
ru: [
  Возможно, вам было интересно, почему в основном цикле мы использовали
  `asm::wfi()` (wait for interrupt, «ждать прерывания»), а не что-то вроде
  `asm::nop()`.
])

#tr(
en: [
  As discussed before, `asm::nop()` means no-op(eration), and is an
  instruction that the CPU executes without doing anything . We definitely
  could have used `asm::nop()` in our main loop instead, and the program
  would have behaved the same way. The microcontroller, on the other hand,
  would behave differently.
],
ru: [
  Как говорилось раньше, `asm::nop()` означает no-operation, «нет
  операции», и это инструкция, которую процессор выполняет, ничего не
  делая. Мы вполне могли бы использовать `asm::nop()` в основном цикле, и
  программа вела бы себя так же. А вот микроконтроллер вёл бы себя
  по-другому.
])

#tr(
en: [
  Calling `asm::wfi()` puts the CPU into "Wait For Interrupt" (WFI) mode.
  When the CPU is in WFI mode, it will sleep until an interrupt wakes it
  up. During sleep, the CPU will stop fetching instructions, turn off some
  clocks and peripherals, and enter a low-power state, but still keep the
  core running. When an interrupt occurs, the CPU will wake up and execute
  as normal.
],
ru: [
  Вызов `asm::wfi()` переводит процессор в режим «Wait For Interrupt»
  (WFI). Когда процессор в режиме WFI, он спит, пока не разбудит его
  прерывание. Во время сна процессор перестаёт выбирать инструкции,
  отключает некоторые тактовые сигналы и периферию и переходит в состояние
  низкого энергопотребления, но ядро при этом продолжает оставаться
  включённым. Когда происходит прерывание, процессор просыпается и
  продолжает работать как обычно.
])

#tr(
en: [
  The main difference between `asm::wfi()` and `asm::nop()` is that the
  NOP instruction completes immediately, and will thus be run repeatedly
  in a loop. The NOP still needs to be fetched from the program memory and
  be executed even though the execution doesn't do anything. Most
  microcontrollers you'll find out there have a low-power mode (some even
  have several, each with varying things staying on and each with
  different power consumption characteristics) that can (and should in a
  lot of cases) be used to save power. The WFI instruction halts execution
  _in a low-power mode_ until an interrupt is received.
],
ru: [
  Главное различие между `asm::wfi()` и `asm::nop()` в том, что инструкция
  NOP выполняется мгновенно, поэтому в цикле она будет выполняться снова и
  снова. NOP всё равно нужно выбрать из памяти программы и выполнить, хотя
  ничего не происходит. У большинства микроконтроллеров, которые вы
  найдёте, есть режим низкого энергопотребления (у некоторых даже
  несколько режимов, в каждом из которых включены разные части и
  потребление различается), который можно (и во многих случаях нужно)
  использовать для экономии энергии. Инструкция WFI останавливает
  выполнение _в режиме низкого энергопотребления_, пока не придёт
  прерывание.
])

#tr(
en: [
  You'll find some interrupt-driven programs that consist of nothing but
  `asm::wfi()` in the main loop, with all program logic being implemented
  in the interrupt handlers.
],
ru: [
  Некоторые программы, управляемые прерываниями, состоят из одного лишь
  `asm::wfi()` в основном цикле, а вся логика программы реализована в
  обработчиках прерываний.
])
