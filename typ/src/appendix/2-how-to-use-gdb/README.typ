#import "../../../config.typ": *

#h1((
  en: [How to use GDB],
  ru: [Как пользоваться GDB],
))
<how-to-use-gdb>

#tr(
en: [
  Below are some useful GDB commands that can help us debug our programs.
  This assumes you have
  #link(<meet-software-flash>)[flashed a program] onto
  your microcontroller and attached GDB to a `cargo-embed` session.
],
ru: [
  Ниже приведены некоторые полезные команды GDB, которые помогут
  отлаживать программы. Предполагается, что вы
  #link(<meet-software-flash>)[прошили программу] в
  микроконтроллер и подключили GDB к сеансу `cargo-embed`.
])

= #tr(
  en: [General Debugging],
  ru: [Общая отладка],
)

#quote(block: true)[
#tr(
en: [
  *NOTE*: Many of the commands you see below can be executed using
  a short form. For example, `continue` can simply be used as `c`, or
  `break $location` can be used as `b $location`. Once you have experience
  with the commands below, try to see how short you can get the commands
  to go before GDB doesn't recognize them!
],
ru: [
  *ПРИМЕЧАНИЕ*: Многие команды ниже можно записывать в сокращённом
  виде. Например, `continue` можно записать как `c`, а `break $location`
  --- как `b $location`. Когда освоитесь с командами ниже, попробуйте
  выяснить, насколько их можно укоротить, прежде чем GDB перестанет их
  распознавать!
])
]

== #tr(
  en: [Dealing with Breakpoints],
  ru: [Работа с точками останова],
)

#tr(
en: [
  - `break $location`: Set a breakpoint at a place in your code. The value
    of `$location` can include:
    - `break *main` - Break on the exact address of the function `main`
    - `break *0x080012f2` - Break on the exact memory location
      `0x080012f2`
    - `break 123` - Break on line 123 of the currently displayed file
    - `break main.rs:123` - Break on line 123 of the file `main.rs`
  - `info break`: Display current breakpoints
  - `delete`: Delete all breakpoints
    - `delete $n`: Delete breakpoint `$n` (`n` being a number. For
      example: `delete $2`)
  - `clear`: Delete breakpoint at next instruction
    - `clear main.rs:$function`: Delete breakpoint at entry of `$function`
      in `main.rs`
    - `clear main.rs:123`: Delete breakpoint on line 123 of `main.rs`
  - `enable`: Enable all set breakpoints
    - `enable $n`: Enable breakpoint `$n`
  - `disable`: Disable all set breakpoints
    - `disable $n`: Disable breakpoint `$n`
],
ru: [
  - `break $location`: установить точку останова в месте вашего кода.
    Значение `$location` может быть таким:
    - `break *main` --- остановка по точному адресу функции `main`
    - `break *0x080012f2` --- остановка по точному адресу памяти
      `0x080012f2`
    - `break 123` --- остановка на строке 123 текущего файла
    - `break main.rs:123` --- остановка на строке 123 файла `main.rs`
  - `info break`: показать текущие точки останова
  - `delete`: удалить все точки останова
    - `delete $n`: удалить точку останова `$n` (`n` --- число, например:
      `delete $2`)
  - `clear`: удалить точку останова на следующей инструкции
    - `clear main.rs:$function`: удалить точку останова на входе в
      `$function` в `main.rs`
    - `clear main.rs:123`: удалить точку останова на строке 123 `main.rs`
  - `enable`: включить все установленные точки останова
    - `enable $n`: включить точку останова `$n`
  - `disable`: отключить все установленные точки останова
    - `disable $n`: отключить точку останова `$n`
])

== #tr(
  en: [Controlling Execution],
  ru: [Управление выполнением],
)

#tr(
en: [
  - `continue`: Begin or continue execution of your program
  - `next`: Execute the next line of your program
    - `next $n`: Repeat `next` `$n` number times
  - `nexti`: Same as `next` but with machine instructions instead
  - `step`: Execute the next line, if the next line includes a call to
    another function, step into that code
    - `step $n`: Repeat `step` `$n` number times
  - `stepi`: Same as `step` but with machine instructions instead
  - `jump $location`: Resume execution at specified location:
    - `jump 123`: Resume execution at line 123
    - `jump 0x080012f2`: Resume execution at address 0x080012f2
],
ru: [
  - `continue`: начать или продолжить выполнение программы
  - `next`: выполнить следующую строку программы
    - `next $n`: повторить `next` `$n` раз
  - `nexti`: то же, что `next`, но для машинных инструкций
  - `step`: выполнить следующую строку; если в ней есть вызов другой
    функции, войти в её код
    - `step $n`: повторить `step` `$n` раз
  - `stepi`: то же, что `step`, но для машинных инструкций
  - `jump $location`: продолжить выполнение с указанного места:
    - `jump 123`: продолжить выполнение со строки 123
    - `jump 0x080012f2`: продолжить выполнение с адреса 0x080012f2
])

== #tr(
  en: [Printing Information],
  ru: [Вывод информации],
)

#tr(
en: [
  - `print /$f $data` - Print the value contained by the variable `$data`.
    Optionally format the output with `$f`, which can include:
    `txt   x: hexadecimal   d: signed decimal   u: unsigned decimal   o: octal   t: binary   a: address   c: character   f: floating point`
    - `print /t 0xA`: Prints the hexadecimal value `0xA` as binary
      (0b1010)
  - `x /$n$u$f $address`: Examine memory at `$address`. Optionally, `$n`
    define the number of units to display, `$u` unit size (bytes,
    halfwords, words, etc.), `$f` any `print` format defined above
    - `x /5i 0x080012c4`: Print 5 machine instructions staring at address
      `0x080012c4`
    - `x/4xb $pc`: Print 4 bytes of memory starting where `$pc` currently
      is pointing
  - `disassemble $location`
    - `disassemble /r main`: Disassemble the function `main`, using `/r`
      to show the bytes that make up each instruction
],
ru: [
  - `print /$f $data` --- вывести значение переменной `$data`. Вывод можно
    форматировать с помощью `$f`, который может быть таким:
    `txt   x: шестнадцатеричный   d: десятичный со знаком   u: десятичный без знака   o: восьмеричный   t: двоичный   a: адрес   c: символ   f: с плавающей точкой`
    - `print /t 0xA`: выводит шестнадцатеричное значение `0xA` в двоичном
      виде (0b1010)
  - `x /$n$u$f $address`: посмотреть память по адресу `$address`.
    Необязательно: `$n` --- количество единиц для вывода, `$u` --- размер
    единицы (байты, полуслова, слова и т. д.), `$f` --- любой из форматов
    `print`, описанных выше
    - `x /5i 0x080012c4`: вывести 5 машинных инструкций, начиная с адреса
      `0x080012c4`
    - `x/4xb $pc`: вывести 4 байта памяти, начиная с адреса, на который
      сейчас указывает `$pc`
  - `disassemble $location`
    - `disassemble /r main`: дизассемблировать функцию `main`; `/r`
      показывает байты, из которых состоит каждая инструкция
])

== #tr(
  en: [Looking at the Symbol Table],
  ru: [Просмотр таблицы символов],
)

#tr(
en: [
  - `info functions $regex`: Print the names and data types of functions
    matched by `$regex`, omit `$regex` to print all functions
    - `info functions main`: Print names and types of defined functions
      that contain the word `main`
  - `info address $symbol`: Print where `$symbol` is stored in memory
    - `info address GPIOC`: Print the memory address of the variable
      `GPIOC`
  - `info variables $regex`: Print names and types of global variables
    matched by `$regex`, omit `$regex` to print all global variables
  - `ptype $data`: Print more detailed information about `$data`
    - `ptype cp`: Print detailed type information about the variable `cp`
],
ru: [
  - `info functions $regex`: вывести имена и типы данных функций,
    подходящих под `$regex`; без `$regex` выводятся все функции
    - `info functions main`: вывести имена и типы определённых функций, в
      названии которых есть слово `main`
  - `info address $symbol`: показать, где в памяти хранится `$symbol`
    - `info address GPIOC`: показать адрес в памяти переменной `GPIOC`
  - `info variables $regex`: вывести имена и типы глобальных переменных,
    подходящих под `$regex`; без `$regex` выводятся все глобальные
    переменные
  - `ptype $data`: вывести более подробную информацию о `$data`
    - `ptype cp`: вывести подробную информацию о типе переменной `cp`
])

== #tr(
  en: [Poking around the Program Stack],
  ru: [Изучение стека программы],
)

#tr(
en: [
  - `backtrace $n`: Print trace of `$n` frames, or omit `$n` to print all
    frames
    - `backtrace 2`: Print trace of first 2 frames
  - `frame $n`: Select frame with number or address `$n`, omit `$n` to
    display current frame
  - `up $n`: Select frame `$n` frames up
  - `down $n`: Select frame `$n` frames down
  - `info frame $address`: Describe frame at `$address`, omit `$address`
    for currently selected frame
  - `info args`: Print arguments of selected frame
  - `info registers $r`: Print the value of register `$r` in selected
    frame, omit `$r` for all registers
    - `info registers $sp`: Print the value of the stack pointer register
      `$sp` in the current frame
],
ru: [
  - `backtrace $n`: вывести трассировку из `$n` кадров; без `$n` выводятся
    все кадры
    - `backtrace 2`: вывести трассировку первых 2 кадров
  - `frame $n`: выбрать кадр с номером или адресом `$n`; без `$n`
    показывается текущий кадр
  - `up $n`: выбрать кадр на `$n` уровней выше
  - `down $n`: выбрать кадр на `$n` уровней ниже
  - `info frame $address`: описать кадр по адресу `$address`; без
    `$address` --- текущий выбранный кадр
  - `info args`: вывести аргументы выбранного кадра
  - `info registers $r`: вывести значение регистра `$r` в выбранном кадре;
    без `$r` --- все регистры
    - `info registers $sp`: вывести значение регистра указателя стека
      `$sp` в текущем кадре
])

== #tr(
  en: [Controlling `cargo-embed` Remotely],
  ru: [Удалённое управление `cargo-embed`],
)

#tr(
en: [
  - `monitor reset`: Reset the CPU, starting execution over again
],
ru: [
  - `monitor reset`: сбросить процессор и начать выполнение заново
])
