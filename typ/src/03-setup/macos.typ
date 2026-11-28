#import "../../config.typ": *

#h1([macOS], offset: whole)
<install-macos>

#let ln_brew = link("http://brew.sh/")[Homebrew]
#tr(
en: [
  All the tools can be installed using #ln_brew:
],
ru: [
  Все инструменты можно установить через #ln_brew:
])

#raw(block: true, lang: "console",
"$ # " + ts(
  en: "GDB debugger - The version in brew is built for all architectures including all of the ARM embedded cores",
  ru: "Отладчик GDB: версия из brew собрана для всех архитектур, включая все встраиваемые ядра ARM",
) + "
$ brew install gdb

$ # Minicom
$ brew install minicom

$ # " + ts(
  en: "lsusb lists USB ports",
  ru: "lsusb выводит список USB-портов",
) + "
$ brew install lsusb
")

#tr(
en: [
  That's all! Go to the #link(<verify-installation>)[next section].
],
ru: [
  Вот и всё! Переходите к #link(<verify-installation>)[следующему разделу].
])
