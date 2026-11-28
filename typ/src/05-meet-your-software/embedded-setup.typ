#import "../../config.typ": *

#h1((
  en: [Embedded Setup],
  ru: [Настройка для встраиваемой разработки],
), offset: whole)
<meet-software-embedded-setup>

#tr(
en: [
  Let's take a look at our first program to compile. Check the
  `examples/init.rs` file:
],
ru: [
  Посмотрим на первую программу, которую будем собирать. Откройте файл
  `examples/init.rs`:
])

#insert-code(read("examples/init.rs"))

#tr(
en: [
  Microcontroller programs are different from standard programs in two
  aspects: `#![no_std]` and `#![no_main]`.
],
ru: [
  Программы для микроконтроллеров отличаются от обычных программ в двух
  аспектах: `#![no_std]` и `#![no_main]`.
])

#tr(
en: [
  The `no_std` attribute says that this program won't use the `std` crate,
  which assumes an underlying OS; the program will instead use the `core`
  crate, a subset of `std` that can run on bare metal systems (that is,
  systems without OS abstractions like files and sockets).
],
ru: [
  Атрибут `no_std` означает, что программа не будет использовать крейт
  `std`, который предполагает наличие операционной системы; вместо этого
  программа будет использовать крейт `core` --- подмножество `std`,
  которое может работать на bare-metal системах (то есть на системах без
  абстракций ОС вроде файлов и сокетов).
])

#let ln_rt = link("https://crates.io/crates/cortex-m-rt")[`cortex-m-rt`]
#tr(
en: [
  The `no_main` attribute says that this program won't use the standard
  `main` interface, which is tailored for command line applications that
  receive arguments.
  Instead of the standard `main` we'll use the `entry` attribute from
  the #ln_rt crate to define a custom entry point.
  In this program we have named the entry
  point `main`, but any other name could have been used.
  The entry point function must have signature `fn() -> !`;
  this type indicates that the function can't return.
  This means that the program never terminates by
  returning from `main`: if the compiler detects that this would be
  possible it will refuse to compile your program.
],
ru: [
  Атрибут `no_main` означает, что программа не использует стандартный
  интерфейс `main`, рассчитанный на консольные приложения, которые
  получают аргументы. Вместо стандартного `main` мы используем атрибут
  `entry` из крейта #ln_rt, чтобы
  определить собственную точку входа. В этой программе точку входа назвали
  `main`, но можно было выбрать любое другое имя. Функция точки входа
  должна иметь сигнатуру `fn() -> !`; этот тип показывает, что функция не
  может вернуть управление. Это значит, что программа никогда не
  завершается возвратом из `main`: если компилятор обнаружит такую
  возможность, он откажется собирать программу.
])

#tr(
en: [
  If you are a careful observer, you'll also notice there is a
  possibly-hidden `.cargo` directory in the Cargo project as well. This
  directory contains a Cargo configuration file `.cargo/config.toml`.
],
ru: [
  Если вы внимательны, то заметите и скрытый каталог `.cargo` в проекте
  Cargo. В нём лежит файл конфигурации Cargo `.cargo/config.toml`.
])

#insert-code(read(".cargo/config.toml"), lang: "toml")

#tr(
en: [
  This file tweaks the linking process to tailor the memory layout of the
  program to the requirements of the target device. This modified linking
  process is a requirement of the `cortex-m-rt` crate. The
  `.cargo/config.toml` file also tells Cargo how to build and run code on
  our MB2.
],
ru: [
  Этот файл настраивает процесс компоновки, подгоняя раскладку памяти
  программы под требования целевого устройства. Изменённый процесс
  линковки --- требование крейта `cortex-m-rt`. Файл `.cargo/config.toml`
  также сообщает Cargo, как собирать и запускать код на нашем MB2.
])

#tr(
en: [
  There is also an `Embed.toml` file here:
],
ru: [
  Здесь также есть файл `Embed.toml`:
])

#insert-code(read("Embed.toml"), lang: "toml")

#tr(
en: [
  This file tells `cargo-embed` that:
  - We are working with an NRF52833.
  - We want to halt the chip after flashing it, so our program stops
    before `main`.
  - We want to disable RTT. RTT is a protocol that allows the chip to send
    text to a debugger. You have already seen RTT in action: it was the
    protocol that sent "Hello World" in chapter 3.
  - We want to enable GDB. This will be required for the debugging
    procedure.
],
ru: [
  Этот файл сообщает `cargo-embed`, что:
  - Мы работаем с NRF52833.
  - После прошивки чип нужно остановить, чтобы программа остановилась до
    `main`.
  - Нужно отключить RTT. RTT --- протокол, который позволяет чипу
    отправлять текст отладчику. Вы уже видели RTT в действии: именно по
    этому протоколу в главе 3 выводилась строка «Hello World».
  - Нужно включить GDB. Это понадобится для отладки.
])

#tr(
en: [
  Now that we've seen what's going on, let's start by building this
  program.
],
ru: [
  Теперь, когда мы разобрались, что происходит, начнём со сборки этой
  программы.
])
