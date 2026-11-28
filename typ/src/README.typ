#import "../config.typ": *

#h1((en: [`micro::bit v2 Embedded Discovery Book`]))

#let ln_rust = link("https://www.rust-lang.org/")[Rust]
#quote(block: true)[
#tr((
en: [
  Discover the world of microcontrollers through #ln_rust!
]))
]

#tr((
en: [
  This book is an introductory course on microcontroller-based embedded
  systems that uses Rust as the teaching language rather than the usual
  C/C++.
]))

= #tr((
  en: [Scope],
))

#tr((
en: [
  The following topics will be covered (eventually, I hope):
  - How to write, build, flash and debug an "embedded" (Rust) program.
  - Functionality ("peripherals") commonly found in microcontrollers:
    Digital input and output, Pulse Width Modulation (PWM), Analog to
    Digital Converters (ADC), common communication protocols like Serial,
    I2C and SPI, etc.
  - Multitasking concepts: cooperative vs preemptive multitasking,
    interrupts, schedulers, etc.
  - Control systems concepts: sensors, calibration, digital filters,
    actuators, open loop control, closed loop control, etc.
]))

= #tr((
  en: [Approach],
))

#tr((
en: [
  - Beginner friendly. No previous experience with microcontrollers or
    embedded systems is required.
  - Hands on. Plenty of exercises to put the theory into practice.
    _You_ will be doing most of the work here.
  - Tool centered. We'll make plenty use of tooling to ease development.
    "Real" debugging, with GDB, and logging will be introduced early on.
    Using LEDs as a debugging mechanism has no place here.
]))

= #tr((
  en: [Non-goals],
))

#tr((
en: [
  What's out of scope for this book:
  - Teaching Rust. There's plenty of material on that topic already. We'll
    focus on microcontrollers and embedded systems.
  - Being a comprehensive text about electric circuit theory or
    electronics. We'll just cover the minimum required to understand how
    some devices work.
  - Covering details such as linker scripts and the boot process. For
    example, we'll use existing tools to help get your code onto your
    board, but not go into detail about how those tools work.

  Also I don't intend to port this material to other development boards;
  this book will make exclusive use of the micro:bit development board.
]))

= #tr((
  en: [Reporting problems],
))

#let url_repository = "https://github.com/rust-embedded/discovery-mb2"
#let url_issues = "https://github.com/rust-embedded/discovery-mb2/issues"
#tr((
en: [
  The source of this book is in #link(url_repository)[this repository].
  If you encounter any typo or problem with the code report it on the
  #link(url_issues)[issue tracker].
]))

= #tr((
  en: [Other embedded Rust resources],
))

#let url_wg = "https://github.com/rust-embedded/wg"
#let url_books = "https://docs.rust-embedded.org"
#let url_faq = "https://docs.rust-embedded.org/faq.html"
#tr((
en: [
  This Discovery book is just one of several embedded Rust resources
  provided by the #link(url_wg)[Embedded Working Group].
  The full selection can be found at
  #link(url_books)[The Embedded Rust Bookshelf].
  This includes the list of #link(url_faq)[Frequently Asked Questions].
]))
