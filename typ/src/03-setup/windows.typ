#import "../../config.typ": *

#h1([Windows], offset: whole)
<install-windows>

= `arm-none-eabi-gdb`

#let url_arm_toolchain = "https://developer.arm.com/downloads/-/arm-gnu-toolchain-downloads"
#tr(
en: [
  Arm provides `.exe` installers for Windows. Grab one from
  #link(url_arm_toolchain)[here],
  and follow the instructions. Just before the installation process
  finishes tick/select the "Add path to environment variable" option. Then
  verify that the tools are in your `%PATH%`:
],
ru: [
  Arm предоставляет установщики `.exe` для Windows. Скачайте нужный
  #link(url_arm_toolchain)[здесь]
  и следуйте инструкциям. Незадолго до завершения установки отметьте пункт
  «Add path to environment variable» (добавить путь в переменную
  окружения). Затем проверьте, что инструменты есть в вашем `%PATH%`:
])

```console
$ arm-none-eabi-gcc -v
(..)
gcc version 5.4.1 20160919 (release) (..)
```

= PuTTY

#let url_putty = "http://www.chiark.greenend.org.uk/~sgtatham/putty/download.html"
#tr(
en: [
  Download the latest `putty.exe` from #link(url_putty)[this site]
  and place it somewhere in your `%PATH%`.
],
ru: [
  Скачайте последнюю версию `putty.exe` с #link(url_putty)[этого сайта]
  и поместите его в папку, которая есть в вашем `%PATH%`.
])

#tr(
en: [
  Now, go to the #link(<verify-installation>)[next section].
],
ru: [
  Теперь перейдите к #link(<verify-installation>)[следующему разделу].
])
