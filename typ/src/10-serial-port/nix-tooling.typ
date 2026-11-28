#import "../../config.typ": *

#h1((
  en: [Linux USB←→serial tooling],
  ru: [Инструменты USB←→serial в Linux],
), offset: whole)
<nix-tooling>

#tr(
en: [
  The MB2's USB emulated serial device shows up in Linux when you connect
  the MB2 to a Linux USB port.
],
ru: [
  Эмулируемое USB-устройство последовательного порта MB2 появляется в
  Linux, когда вы подключаете MB2 к USB-порту Linux-компьютера.
])

= #tr(
  en: [Connecting the MB2 board],
  ru: [Подключение платы MB2],
)

#tr(
en: [
  If you connect the MB2 board to your computer you should see a new TTY
  device appear in `/dev`.
],
ru: [
  Если подключить плату MB2 к компьютеру, в `/dev` должно появиться новое
  устройство TTY.
])

```console
$ sudo dmesg -T | tail | grep -i tty
[63712.446286] cdc_acm 1-1.7:1.1: ttyACM0: USB ACM device
```

#tr(
en: [
  This is the USB←→serial device. On Linux, it's named `tty` (for
  "TeleTYpe", believe it or not). It should show up as `ttyACM0`, or maybe
  `ttyUSB0`. If other "ACM" devices are plugged in, the number will be
  higher. (On Mac OS `ls /dev/cu.usbmodem*` will show the serial device.)
],
ru: [
  Это и есть USB←→serial устройство. В Linux оно называется `tty` (от
  «TeleTYpe», хотите верьте, хотите нет). Оно должно появиться как
  `ttyACM0` или, возможно, `ttyUSB0`. Если подключено больше устройств
  «ACM», номер будет больше. (В macOS последовательное устройство
  показывает `ls /dev/cu.usbmodem*`.)
])

#tr(
en: [
  But what exactly is `ttyACM0`? It's a file of course! Everything is a
  file in Unix:
],
ru: [
  Но что же такое `ttyACM0`? Конечно же, это файл! В Unix всё является
  файлом:
])

```
$ ls -l /dev/ttyACM0
crw-rw----+ 1 root plugdev 166, 0 Jan 21 11:56 /dev/ttyACM0
```

#tr(
en: [
  Note that you will need to be either running as `root` (not advised) or
  a member of the group that appears in the `ls` output (usually `plugdev`
  or `dialout`) to read and write this device. You can then send out data
  by simply writing to this file:
],
ru: [
  Обратите внимание: чтобы читать и писать в это устройство, нужно либо
  работать от `root` (не рекомендуется), либо быть членом группы, которая
  указана в выводе `ls` (обычно `plugdev` или `dialout`). Тогда данные
  можно отправить, просто записав их в этот файл:
])

```console
$ echo 'Hello, world!' > /dev/ttyACM0
```

#tr(
en: [
  You should see the orange LED on the MB2, right next to the USB port,
  blink for a moment, whenever you enter this command. The bit rate and
  other serial parameters may not be set up right for the MB2 serial port,
  but the MB2 can tell that it is being sent serial.
],
ru: [
  Каждый раз при выполнении этой команды оранжевый светодиод на MB2 рядом
  с USB-портом должен на мгновение мигнуть. Скорость передачи и другие
  параметры порта могут быть настроены не для последовательного порта MB2,
  но MB2 всё равно понимает, что ему что-то отправляют по
  последовательному каналу.
])

= minicom

#tr(
en: [
  We'll use the program `minicom` to interact with the serial device using
  the keyboard. We will use the default settings of modern `minicom`:
  115200 bps, 8 data bits, one stop bit, no parity bits, no flow control.
  (115200 bps happens to be a rate that will work with the MB2.)
],
ru: [
  Для взаимодействия с последовательным устройством с клавиатуры будем
  использовать программу `minicom`. Настройки возьмём по умолчанию для
  современного `minicom`: 115200 bps, 8 бит данных, один стоповый бит, без
  бита чётности, без управления потоком. (Скорость 115200 bps как раз
  подходит для MB2.)
])

```console
$ minicom -D /dev/ttyACM0
```

#tr(
en: [
  This tells `minicom` to open the serial device at `/dev/ttyACM0`. A
  text-based user interface (TUI) will pop out.
],
ru: [
  Эта команда говорит `minicom` открыть последовательное устройство
  `/dev/ttyACM0`. Появится текстовый пользовательский интерфейс (TUI).
])

#let (src, alt) = ("../assets/minicom.png", "minicom")
#if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
  )
} else {
  figure(
    image(src),
    caption: alt,
  )
}

#tr(
en: [
  You can now send data using the keyboard! Go ahead and type something.
  Note that the text UI will _not_ echo back what you type. If you
  pay attention to the yellow LED on top of the MB2 though, you will
  notice that it blinks whenever you type something.
],
ru: [
  Теперь можно отправлять данные с клавиатуры! Попробуйте что-нибудь
  напечатать. Обратите внимание: текстовый интерфейс _не_ выводит
  обратно то, что вы печатаете. Однако если посмотреть на жёлтый светодиод
  сверху на MB2, вы заметите, что он мигает при каждом вводе.
])

= #tr(
  en: [`minicom` commands],
  ru: [Команды `minicom`],
)

#tr(
en: [
  `minicom` exposes commands via keyboard shortcuts. On Linux, the
  shortcuts start with `Ctrl+A`. (On Mac, the shortcuts start with the
  `Meta` key.) Some useful commands below:
  - `Ctrl+A` + `Z`. Minicom Command Summary
  - `Ctrl+A` + `C`. Clear the screen
  - `Ctrl+A` + `X`. Exit and reset
  - `Ctrl+A` + `Q`. Quit with no reset
],
ru: [
  `minicom` предоставляет команды через сочетания клавиш. В Linux они
  начинаются с `Ctrl+A`. (В macOS --- с клавиши `Meta`\.) Некоторые
  полезные команды:
  - `Ctrl+A` + `Z`. Сводка команд Minicom
  - `Ctrl+A` + `C`. Очистить экран
  - `Ctrl+A` + `X`. Выйти и сбросить
  - `Ctrl+A` + `Q`. Выйти без сброса
])

#quote(block: true)[
#tr(
en: [
  *NOTE* Mac users: In the above commands, replace `Ctrl+A` with
  `Meta`.
],
ru: [
  *ПРИМЕЧАНИЕ* Пользователи Mac: в командах выше замените `Ctrl+A`
  на `Meta`.
])
]
