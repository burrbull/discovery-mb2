#import "../../config.typ": *

#h1((
  en: [Setting up a development environment],
  ru: [Настройка среды разработки],
))

#tr(
en: [
  Dealing with microcontrollers involves several tools as we'll be dealing
  with an architecture different from your computer's and we'll have to
  run and debug programs on a "remote" device.
],
ru: [
  Работа с микроконтроллерами требует нескольких инструментов: нам
  предстоит иметь дело с архитектурой, отличной от архитектуры вашего
  компьютера, и запускать и отлаживать программы на «удалённом»
  устройстве.
])

= #tr(
  en: [Documentation],
  ru: [Документация],
)

#let ln_mb2_docs = link("https://tech.microbit.org")
#tr(
en: [
  Tooling is not everything though. Without documentation, it is pretty
  much impossible to work with microcontrollers. The official MB2
  technical documentation is at #ln_mb2_docs.
  We will reference other technical documentation throughout the book.
],
ru: [
  Но инструменты --- не всё. Без документации работать с
  микроконтроллерами практически невозможно. Официальная техническая
  документация MB2 находится по адресу #ln_mb2_docs.
  В книге мы будем ссылаться и на другую техническую документацию.
])

= #tr(
  en: [Tools],
  ru: [Инструменты],
)
<setup-tools>

#let ln_binutils = link("https://github.com/rust-embedded/cargo-binutils")[`cargo-binutils`]
#let ln_probe_rs_about = link("https://probe.rs/docs/overview/about-probe-rs/")[`probe-rs-tools`]
#tr(
en: [
  We'll use all the tools listed below. Where a minimum version is not
  specified, any recent version should work but we have listed the version
  we have tested.
  - Rust 1.79.0 or a newer toolchain.
  - `gdb-multiarch`. This is a debugging tool. The oldest tested version
    is 10.2, but other versions will most likely work as well. If your
    distribution/platform does not have `gdb-multiarch` available
    `arm-none-eabi-gdb` will do the trick as well. Furthermore, some
    normal `gdb` binaries are built with multiarch capabilities as well:
    you can find further information about this in the debugging chapter
    of this book.
  - #ln_binutils. Version 0.3.6 or newer.
  - #ln_probe_rs_about. Version 0.24.0 or newer.
  - `minicom` on Linux and macOS. Tested version: 2.7.1. Other versions
    will most likely work as well though.
  - `PuTTY` on Windows.
],
ru: [
  Мы будем использовать все перечисленные ниже инструменты. Там, где
  минимальная версия не указана, должна подойти любая свежая версия, но мы
  указываем версию, которую проверяли сами.
  - Rust 1.79.0 или более новый тулчейн.
  - `gdb-multiarch`. Это отладчик. Самая старая проверенная версия ---
    10.2, но и другие версии, скорее всего, тоже подойдут. Если
    `gdb-multiarch` недоступен в вашем дистрибутиве или платформе,
    подойдёт и `arm-none-eabi-gdb`. Кроме того, некоторые обычные сборки
    `gdb` поддерживают несколько архитектур: подробнее об этом рассказано
    в главе про отладку этой книги.
  - #ln_binutils. Версия 0.3.6 или новее.
  - #ln_probe_rs_about. Версия 0.24.0 или новее.
  - `minicom` в Linux и macOS. Проверенная версия: 2.7.1.
    Другие версии, скорее всего, тоже подойдут.
  - `PuTTY` в Windows.
])

#tr(
en: [
  Next, follow OS-agnostic installation instructions for a few of the
  tools:
],
ru: [
  Далее выполните универсальные инструкции по установке некоторых
  инструментов:
])

== #tr(
  en: [`rustc` & Cargo],
  ru: [`rustc` и Cargo],
)

#let ln_rustup = link("https://rustup.rs")
#tr(
en: [
  Install rustup by following the instructions at #ln_rustup.
],
ru: [
  Установите rustup, следуя инструкциям на #link("https://rustup.rs").
])

#tr(
en: [
  If you already have rustup installed, double check that you are on the
  stable channel and your stable toolchain is up-to-date. `rustc -V`
  should return a date and version no older than the one shown below:
],
ru: [
  Если rustup у вас уже установлен, убедитесь, что вы используете канал
  stable и что ваш стабильный тулчейн обновлён. Команда `rustc -V` должна
  выводить дату и версию не старше той, что показана ниже:
])

```console
$ rustc -V
rustc 1.79.0 (129f3b996 2024-06-10)
```

== `cargo-binutils`

```console
$ rustup component add llvm-tools
$ cargo install cargo-binutils --vers '^0.3'
$ cargo size --version
cargo-size 0.3.6
```

== `probe-rs-tools`

#tr(
en: [
  *NOTE* If you already have old versions of `probe-run`,
  `probe-rs` or `cargo-embed` installed on your system, remove them before
  starting this step, as they could conceivably cause problems for you
  down the line. In particular, `probe-run` no longer officially exists.
  Try these as needed:
],
ru: [
  *ПРИМЕЧАНИЕ* Если в системе уже установлены старые версии
  `probe-run`, `probe-rs` или `cargo-embed`, удалите их перед этим шагом:
  они могут впоследствии вызвать проблемы. В частности, `probe-run`
  официально больше не существует. При необходимости попробуйте такие
  команды:
])

```console
$ cargo uninstall cargo-embed
$ cargo uninstall probe-run
$ cargo uninstall probe-rs
$ cargo uninstall probe-rs-cli
```

#let ln_probe_rs = link("https://probe.rs")
#let url_probe_rs_prerequisites = "https://probe.rs/docs/getting-started/installation/"
#let ln_probe_rs2 = link("https://probe.rs/")[`probe-rs`]
#tr(
en: [
  In order to install `probe-rs-tools`, go to #ln_probe_rs
  and follow the current installation instructions there.
  - *NOTE* If you prefer to install `probe-rs-tools` using
    `cargo install`, you can try the following steps. Folks have
    experienced frequent failures with this approach, but you are welcome
    to give it a go.
    + Upgrade to the most recent stable Rust.
    + Install the `probe-rs-tools` binary
      #link(url_probe_rs_prerequisites)[prerequisites].
      (The linked instructions are part of the more general
      #ln_probe_rs2 embedded debugging toolkit
      documentation.)
    + Try the install

      ```console
      $ cargo install --locked probe-rs-tools
      ```
],
ru: [
  Чтобы установить `probe-rs-tools`, перейдите на
  #ln_probe_rs и следуйте актуальным инструкциям по
  установке.
  - *ПРИМЕЧАНИЕ* Если вы предпочитаете установить `probe-rs-tools`
    через `cargo install`, можно попробовать следующие шаги. С этим
    способом часто возникают сбои, но попробовать его вы можете.
    + Обновите Rust до самой свежей стабильной версии.
    + Установите
      #link(url_probe_rs_prerequisites)[необходимые зависимости]
      для `probe-rs-tools`. (Ссылка ведёт на часть общей документации
      #ln_probe_rs2, набора инструментов для
      отладки встраиваемых систем.)
    + Попробуйте установку:

      ```console
      $ cargo install --locked probe-rs-tools
      ```
])

#tr(
en: [
  Installing `probe-rs-tools` will install several useful tools, including
  `probe-rs` and `cargo-embed` (which is normally run as a Cargo command).
  Check that things are working before proceeding.
],
ru: [
  Установка `probe-rs-tools` поставит несколько полезных инструментов, в
  том числе `probe-rs` и `cargo-embed` (который обычно запускается как
  команда Cargo). Перед тем как двигаться дальше, проверьте, что всё работает.
])

```
$ cargo embed --version
cargo-embed 0.24.0 (git commit: crates.io)
```

== #tr(
  en: [This repository],
  ru: [Этот репозиторий],
)

#let url_repository = "https://github.com/rust-embedded/discovery-mb2/"
#tr(
en: [
  This book also contains some small Rust codebases used in various
  chapters: the easiest way to use these is to download the book's source
  code. You can do this in one of the following ways:
  - Visit the #link(url_repository)[repository],
    click the green "Code" button and then the "Download Zip" one.
  - Clone it using `git` (if you know `git` you presumably already have it
    installed) from the same repository as linked in the Zip approach.
],
ru: [
  Книга также содержит небольшие проекты на Rust, которые используются в
  разных главах. Проще всего воспользоваться ими, скачав исходный код
  книги. Сделать это можно одним из следующих способов:
  - Откройте #link(url_repository)[репозиторий],
    нажмите зелёную кнопку «Code», а затем «Download ZIP».
    Книга находится в каталоге `discovery-mb2`.
  - Склонируйте его с помощью `git` (если вы знаете `git`, он у вас,
    скорее всего, уже установлен) из того же репозитория, который указан
    выше для ZIP-архива.
])

== #tr(
  en: [OS specific instructions],
  ru: [Инструкции для конкретной ОС],
)

#tr(
en: [
  Now follow the instructions specific to the OS you are using:
  - #link(<install-linux>)[Linux]
  - #link(<install-windows>)[Windows]
  - #link(<install-macos>)[macOS]
],
ru: [
  Теперь следуйте инструкциям для вашей операционной системы:
  - #link(<install-linux>)[Linux]
  - #link(<install-windows>)[Windows]
  - #link(<install-macos>)[macOS]
])
