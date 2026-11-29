#import "../../config.typ": *

#h1((en: [Windows tooling]),
  offset: whole
)
<windows-tooling>

#tr(
en: [
  Start by unplugging your MB2.
])

#tr(
en: [
  Before plugging the MB2 back in, run the following command on the
  terminal:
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
])

#tr(
en: [
  Now, plug in the MB2 and run the `mode` command again. If you see a new
  `COM` port appear on the list, then that's the COM port assigned to the
  serial functionality on the MB2.
])

#tr(
en: [
  Now launch `putty`. A GUI will pop out.
])

#let (src, alt) = ("../assets/putty-settings.png", "PuTTY settings")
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
])

#tr(
en: [
  Finally, click the Open button. A console will show up now:
])

#let (src, alt) = ("../assets/putty-console.png", "PuTTY console")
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
])
