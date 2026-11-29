#import "../../../config.typ": *

#h1((
  en: [General troubleshooting],
  ru: [Устранение неполадок],
))
<general-troubleshooting>

= #tr(
  en: [`cargo-embed` problems],
  ru: [Проблемы с `cargo-embed`],
)

#tr(
en: [
  Most `cargo-embed` problems are related to not having installed the
  `udev` rules properly on Linux, so make sure you got that right.
],
ru: [
  Большинство проблем с `cargo-embed` связано с тем, что правила `udev` в
  Linux установлены неправильно, так что убедитесь, что вы сделали всё
  правильно.
])

#let url_issues = "https://github.com/rust-embedded/discovery-mb2/issues"
#let url_matrix = "https://matrix.to/#/#rust-embedded:matrix.org"
#let url_matrix_probe_rs = "https://matrix.to/#/#probe-rs:matrix.org"
#tr(
en: [
  If you are stuck, you can open an issue in the
  #link(url_issues)[`discovery` issue tracker] or visit the
  #link(url_matrix)[Rust Embedded matrix channel] or the
  #link(url_matrix_probe_rs)[probe-rs matrix channel]
  and ask for help there.
],
ru: [
  Если застряли, можно открыть issue в
  #link(url_issues)[трекере `discovery`] или зайти в
  #link(url_matrix)[чат Rust Embedded в Matrix] или
  #link(url_matrix_probe_rs)[чат probe-rs в Matrix] и попросить помощи.
])

= #tr(
  en: [Cargo problems],
  ru: [Проблемы с Cargo],
)

== #tr(
  en: ["can't find crate for `core`"],
  ru: ["can't find crate for `core`"],
)

#tr(
en: [
  _Symptoms_:
],
ru: [
  _Симптомы_:
])

```
   Compiling volatile-register v0.1.2
   Compiling rlibc v1.0.0
   Compiling r0 v0.1.0
error[E0463]: can't find crate for `core`

error: aborting due to previous error

error[E0463]: can't find crate for `core`

error: aborting due to previous error

error[E0463]: can't find crate for `core`

error: aborting due to previous error

Build failed, waiting for other jobs to finish...
Build failed, waiting for other jobs to finish...
error: Could not compile `r0`.

To learn more, run the command again with --verbose.
```

#tr(
en: [
  _Cause_:
],
ru: [
  _Причина_:
])

#tr(
en: [
  You forgot to install the proper target for your microcontroller
  `thumbv7em-none-eabihf`.
],
ru: [
  Вы забыли установить нужную цель (target) для вашего микроконтроллера
  `thumbv7em-none-eabihf`.
])

#tr(
en: [
  _Fix_:
],
ru: [
  _Решение_:
])

#tr(
en: [
  Install the proper target.
],
ru: [
  Установите нужную цель.
])

```console
$ rustup target add thumbv7em-none-eabihf
```

== #tr(
  en: [Unable to flash the device: `No loadable segments were found in the ELF file`],
  ru: [Не удаётся прошить устройство: `No loadable segments were found in the ELF file`],
)

#tr(
en: [
  _Symptoms_:
],
ru: [
  _Симптомы_:
])

```console
> cargo embed
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 0.04s
      Config default
      Target /home/user/embedded/target/thumbv7em-none-eabihf/debug/examples/init
 WARN probe_rs::flashing::loader: No loadable segments were found in the ELF file.
       Error No loadable segments were found in the ELF file.
```

#tr(
en: [
  _Cause_:
],
ru: [
  _Причина_:
])

#tr(
en: [
  Cargo needs to know how to build and link the program to the
  requirements of the target device. You therefore need to set the correct
  parameters in the `.cargo/config.toml` file.
],
ru: [
  Cargo должен знать, как собрать программу и как её скомпоновать под
  требования целевого устройства. Поэтому нужно задать правильные
  параметры в файле `.cargo/config.toml`.
])

#tr(
en: [
  _Fix_:
],
ru: [
  _Решение_:
])

#tr(
en: [
  Add a `.cargo/config.toml` file with the correct parameters:
],
ru: [
  Добавьте файл `.cargo/config.toml` с правильными параметрами:
])

#insert-code(read("../../05-meet-your-software/.cargo/config.toml"), lang: "toml")

#tr(
en: [
  See #link(<meet-software-embedded-setup>)[Embedded Setup] for further details.
],
ru: [
  Подробности см. в разделе
  #link(<meet-software-embedded-setup>)[Настройка для встраиваемой разработки].
])
