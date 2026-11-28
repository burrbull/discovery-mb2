#import "../../config.typ": *

#h1((
  en: [The MB2 Speaker],
), offset: whole)

#tr(
en: [
  Your MB2 has a built-in speaker --- the large black square device
  labeled "SPEAKER" in the middle of the back of the board.
])

#tr(
en: [
  The speaker works by moving air in response to a GPIO pin: when the
  speaker pin is high (3.3V) a diaphragm inside --- the "speaker cone" ---
  is pushed all the way out; when the speaker pin is low (GND) it is
  pulled all the way back in. As air is pushed out and sucked back in, it
  flows in and out of the tiny rectangular hole --- the "speaker port" ---
  on the side of the device. Do this fast enough, and the pressure changes
  will make a sound.
])

#let (src, alt) = ("../assets/speaker.svg", "Speaker")
#if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
    height: 350,
    class: "white_bg",
  )
} else {
  figure(
    image(
      src,
      height: 20em,
    ),
    caption: alt,
  )
}

#tr(
en: [
  With the right hardware driving it, this speaker cone could actually be
  moved to any position in its range with an appropriate current. This
  would allow fairly good reproduction of any sound, like a "normal"
  speaker. Unfortunately, limitations in the MB2 hardware controlling the
  speaker mean that only the full-in and full-out positions are readily
  available.
])

#tr(
en: [
  Let's push the speaker cone out and then in 220 times per second. This
  will produce a "square" 220-cycles-per-second pressure wave. The unit
  "cycles-per-second" is Hertz; we will be producing a 220Hz tone (a
  musical "A3"), which is not unpleasant on this shrill speaker.
])

#tr(
en: [
  We'll make our tone play for five seconds and then stop. It is important
  to remember that our program lives in flash on the MB2 --- the tone will
  start up again each time we reset or even power on the MB2. If we let
  the tone run forever, this behavior can rapidly become quite annoying.
])

#tr(
en: [
  Here's the code (`examples/square-wave.rs`).
])

#insert-code(read("examples/square-wave.rs"))
