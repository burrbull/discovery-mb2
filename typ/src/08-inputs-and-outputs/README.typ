#import "../../config.typ": *

#h1((en: [Inputs and Polling]))

#tr((
en: [
  In earlier chapters, we've explored GPIO pins primarily as
  outputs---driving LEDs on and off. However, GPIO pins can also be
  configured as inputs, allowing your program to read signals from the
  physical world, like button presses or switch toggles. In this chapter,
  we'll learn how to read these input signals and do something useful with
  them.
]))

= #tr((
  en: [Reading Button State],
))

#let url_pinmap = "https://tech.microbit.org/hardware/schematic/#v2-pinmap"
#tr((
en: [
  The micro:bit v2 has two physical buttons, Button A and Button B,
  connected to GPIO pins configured as inputs. Specifically, Button A is
  connected to pin P0.14, and Button B to pin P0.23. (You can verify this
  from the official
  #link(url_pinmap)[pinmap table].)
]))

#tr((
en: [
  Reading the state of a GPIO input involves checking whether the voltage
  level at the pin is high (3.3V, logic level 1) or low (0V, logic level
  0). Each button on the micro:bit is connected to a pin. When the button
  is _not_ pressed, that pin is held high; when the button is
  pressed, the pin is held low.
]))

#tr((
en: [
  Let's now apply this knowledge to reading the state of Button A by
  checking if the button is "low" (pressed).
]))

#insert-code(read("examples/button-a-bsp.rs"))

#tr((
en: [
  We spin looking at the button state, and report anytime that state
  changes.
]))
