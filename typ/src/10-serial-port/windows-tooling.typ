#import "../../config.typ": *

#h1((
  en: [Windows tooling],
  ru: [Инструменты для Windows],
), offset: whole)
<windows-tooling>

#tr(
en: [
  Start by unplugging your MB2.
],
ru: [
  Начните с того, что отключите MB2.
])

#tr(
en: [
  Before plugging the MB2 back in, run the following command on the
  terminal:
],
ru: [
  Перед тем как подключить MB2 обратно, выполните в терминале такую
  команду:
])

```console
$ mode
```

#tr(
en: [
  It will print a list of devices that are connected to your computer. The
  ones that start with `COM` in their names are serial devices. This is
  the kind of device we'll be working with. Take note of all the `COM`
  ports' `mode` outputs _before_ plugging the serial module.
],
ru: [
  Команда выведет список устройств, подключённых к компьютеру. Устройства,
  в названии которых есть `COM`, --- последовательные. Именно с такими
  устройствами мы и будем работать. Запомните вывод `mode` по всем портам
  `COM` _до_ того, как подключите последовательный модуль.
])

#tr(
en: [
  Now, plug in the MB2 and run the `mode` command again. If you see a new
  `COM` port appear on the list, then that's the COM port assigned to the
  serial functionality on the MB2.
],
ru: [
  Теперь подключите MB2 и снова выполните команду `mode`. Если в списке
  появился новый порт `COM`, значит, именно он назначен для
  последовательной связи с MB2.
])

#tr(
en: [
  Now launch `putty`. A GUI will pop out.
],
ru: [
  Теперь запустите `putty`. Откроется графическое окно.
])

#let (src, alt) = (
  "../assets/putty-settings.png",
  ts(
    en: "PuTTY settings",
    ru: "Настройки PuTTY",
  )
)
#if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
    width: 500,
  )
} else {
  figure(
      image(
        src,
        width: 28.4em,
      ),
    caption: alt,
  )
}

#tr(
en: [
  On the starter screen, which should have the "Session" category open,
  pick "Serial" as the "Connection type". On the "Serial line" field enter
  the `COM` device you got on the previous step, for example `COM3`.
],
ru: [
  На начальном экране, где должна быть открыта категория «Session»,
  выберите «Serial» в поле «Connection type». В поле «Serial line» введите
  порт `COM`, полученный на предыдущем шаге, например `COM3`.
])

#tr(
en: [
  Next, pick the "Connection/Serial" category from the menu on the left.
  On this new view, make sure that the serial port is configured as
  follows:
  - "Speed (baud)": 115200
  - "Data bits": 8
  - "Stop bits": 1
  - "Parity": None
  - "Flow control": None
],
ru: [
  Затем выберите в меню слева категорию «Connection/Serial». На этом
  экране убедитесь, что последовательный порт настроен так:
  - «Speed (baud)»: 115200
  - «Data bits»: 8
  - «Stop bits»: 1
  - «Parity»: None
  - «Flow control»: None
])

#tr(
en: [
  Finally, click the Open button. A console will show up now:
],
ru: [
  Наконец, нажмите кнопку Open. Появится консоль:
])

#let (src, alt) = (
  "../assets/putty-console.png",
  ts(
    en: "PuTTY console",
    ru: "Консоль PuTTY",
  )
)
#if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
    width: 500,
  )
} else {
  figure(
      image(
        src,
        width: 28.4em,
      ),
    caption: alt,
  )
}

#tr(
en: [
  If you type on this console, the yellow LED on top of the MB2 will
  blink. Each keystroke should make the LED blink once. Note that the
  console won't echo back what you type so the screen will remain blank.
],
ru: [
  Если печатать в этой консоли, жёлтый светодиод сверху на MB2 будет
  мигать. Каждое нажатие клавиши должно заставлять светодиод мигнуть один
  раз. Обратите внимание: консоль не выводит обратно введённый текст,
  поэтому экран останется пустым.
])
