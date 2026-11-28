#import "../../config.typ": *

#h1((
  en: [Build it],
  ru: [Сборка],
), offset: whole)

#tr(
en: [
  The first step is to build our "binary" crate. Because the
  microcontroller has a different architecture than your computer we'll
  have to cross compile. Cross compiling in Rust land is as simple as
  passing an extra `--target` flag to `rustc`or Cargo. The complicated
  part is figuring out the argument of that flag: the _name_ of the
  target.
],
ru: [
  Первый шаг --- собрать наш «бинарный» крейт. Поскольку архитектура
  микроконтроллера отличается от архитектуры вашего компьютера, придётся
  выполнять кросс-компиляцию. В мире Rust кросс-компиляция делается
  просто: нужно передать дополнительный флаг `--target` в `rustc` или
  Cargo. Сложнее всего понять, какой аргумент передать этому флагу:
  _название_ цели (target).
])

#tr(
en: [
  As we already know the microcontroller on the micro:bit v2 has a
  Cortex-M4F processor in it. `rustc` knows how to cross-compile to the
  Cortex-M architecture and provides several different targets that cover
  the different processors families within that architecture:
  - `thumbv6m-none-eabi`, for the Cortex-M0 and Cortex-M1 processors
  - `thumbv7m-none-eabi`, for the Cortex-M3 processor
  - `thumbv7em-none-eabi`, for the Cortex-M4 and Cortex-M7 processors
  - `thumbv7em-none-eabihf`, for the Cortex-M4#[*F*] and
    Cortex-M7#[*F*] processors
  - `thumbv8m.main-none-eabi`, for the Cortex-M33 and Cortex-M35P
    processors
  - `thumbv8m.main-none-eabihf`, for the Cortex-M33#[*F*] and
    Cortex-M35P#[*F*] processors
],
ru: [
  Как мы уже знаем, в микроконтроллере micro:bit v2 стоит процессор
  Cortex-M4F. `rustc` умеет кросс-компилировать под архитектуру Cortex-M и
  предоставляет несколько целей, которые покрывают разные семейства
  процессоров в этой архитектуре:
  - `thumbv6m-none-eabi` --- для процессоров Cortex-M0 и Cortex-M1
  - `thumbv7m-none-eabi` --- для процессора Cortex-M3
  - `thumbv7em-none-eabi` --- для процессоров Cortex-M4 и Cortex-M7
  - `thumbv7em-none-eabihf` --- для процессоров Cortex-M4#[*F*] и
    Cortex-M7#[*F*]
  - `thumbv8m.main-none-eabi` --- для процессоров Cortex-M33 и Cortex-M35P
  - `thumbv8m.main-none-eabihf` --- для процессоров Cortex-M33#[*F*] и
    Cortex-M35P#[*F*]
])

#tr(
en: [
  "Thumb" here refers to a version of the Arm instruction set that has
  smaller instructions for reduced code size (it's a pun, see). The
  `hf`/`F` parts have hardware floating point acceleration. This will make
  numeric computations involving fractional ("floating decimal point")
  computations much faster.
],
ru: [
  «Thumb» здесь означает версию системы команд Arm с более короткими
  инструкциями, которые уменьшают размер кода (это игра слов). Части
  `hf`/`F` означают аппаратное ускорение операций с плавающей точкой.
  Благодаря этому вычисления с дробными числами («числами с плавающей
  точкой») работают заметно быстрее.
])

#tr(
en: [
  For the micro:bit v2, we'll want the `thumbv7em-none-eabihf` target.
],
ru: [
  Для micro:bit v2 нам понадобится цель `thumbv7em-none-eabihf`.
])

#tr(
en: [
  Before cross-compiling you have to download a pre-compiled version of
  the standard library (a reduced version of it, actually) for your
  target. That's done using `rustup`:
],
ru: [
  Перед кросс-компиляцией нужно скачать предварительно собранную версию
  стандартной библиотеки (точнее, её урезанную версию) для вашей цели. Это
  делается с помощью `rustup`:
])

```console
$ rustup target add thumbv7em-none-eabihf
```

#tr(
en: [
  You only need to do the above step once; `rustup` will then update this
  target (re-installing a new standard library `rust-std` component that
  contains the `core` library we use) whenever you update your toolchain.
  Therefore you can skip this step if you have already added the necessary
  target while
  #link(<verifying-cargo-embed>)[verifying your setup].
],
ru: [
  Этот шаг нужно выполнить только один раз: затем `rustup` будет обновлять
  эту цель (переустанавливая новый компонент стандартной библиотеки
  `rust-std`, который содержит используемую нами библиотеку `core`) при
  каждом обновлении тулчейна. Поэтому этот шаг можно пропустить, если вы
  уже добавили нужную цель при
  #link(<verifying-cargo-embed>)[проверке установки].
])

#tr(
en: [
  With the `rust-std` component in place you can now cross compile the
  program using Cargo. Make sure you are in the
  `mdbook/src/05-meet-your-software` directory in the Git repo, then
  build. This initial code is an example, so we compile it as such.
],
ru: [
  Когда компонент `rust-std` установлен, можно кросс-компилировать
  программу с помощью Cargo. Убедитесь, что вы находитесь в каталоге
  `discovery-mb2/src/05-meet-your-software` репозитория Git, и выполните
  сборку. Этот начальный код --- пример, поэтому собираем его как пример.
])

```console
$ cargo build --example init
   Compiling semver-parser v0.7.0
   Compiling proc-macro2 v1.0.86
   ...

    Finished dev [unoptimized + debuginfo] target(s) in 33.67s
```

#quote(block: true)[
#tr(
en: [
  *NOTE* Be sure to compile this crate _without_
  optimizations. The provided `Cargo.toml` file and build command above
  will ensure optimizations are off as long as you _don't_ pass
  `cargo` the `--release` flag.
],
ru: [
  *ПРИМЕЧАНИЕ* Убедитесь, что собираете этот крейт _без_
  оптимизаций. Предоставленный файл `Cargo.toml` и команда сборки выше
  гарантируют, что оптимизации выключены, пока вы _не_ передаёте
  `cargo` флаг `--release`.
])
]

#tr(
en: [
  OK, now we have produced an executable. This executable won't blink any
  LEDs: it's just a simplified version that we will build upon later in
  the chapter. As a sanity check, let's verify that the produced
  executable is actually an Arm binary. (The command below is equivalent
  to
],
ru: [
  Итак, мы получили исполняемый файл. Он не будет мигать светодиодами: это
  упрощённая версия, на основе которой мы позже построим остальное в этой
  главе. Для проверки убедимся, что полученный файл действительно является
  бинарником для Arm. (Команда ниже эквивалентна
])

```
readelf -h ../../../target/thumbv7em-none-eabihf/debug/examples/init
```

#tr(
en: [
  on systems that have `readelf`.)
],
ru: [
  в системах, где есть `readelf`.)
])

```console
$ cargo readobj --example init -- --file-headers
    Finished dev [unoptimized + debuginfo] target(s) in 0.01s
ELF Header:
  Magic:   7f 45 4c 46 01 01 01 00 00 00 00 00 00 00 00 00
  Class:                             ELF32
  Data:                              2's complement, little endian
  Version:                           1 (current)
  OS/ABI:                            UNIX - System V
  ABI Version:                       0
  Type:                              EXEC (Executable file)
  Machine:                           Arm
  Version:                           0x1
  Entry point address:               0x117
  Start of program headers:          52 (bytes into file)
  Start of section headers:          793112 (bytes into file)
  Flags:                             0x5000400
  Size of this header:               52 (bytes)
  Size of program headers:           32 (bytes)
  Number of program headers:         4
  Size of section headers:           40 (bytes)
  Number of section headers:         21
  Section header string table index: 19
```

#tr(
en: [
  If your numbers don't exactly match these, don't worry: a lot of this is
  quite dependent on the current build environment.
],
ru: [
  Если ваши числа не совпадают в точности, не волнуйтесь: многое из этого
  сильно зависит от текущего окружения сборки.
])

#tr(
en: [
  Next, we'll flash the program into our microcontroller.
],
ru: [
  Далее мы прошьём программу в наш микроконтроллер.
])
