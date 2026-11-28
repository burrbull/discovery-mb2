#import "../../config.typ": *

#h1((en: [Hardware/knowledge requirements]))

#let url_edition_guide = "https://rust-lang-nursery.github.io/edition-guide/"
#tr((
en: [
  The primary knowledge requirement to read this book is to know
  _some_ Rust. It's hard for me to quantify _some_. Being
  familiar with the basics of generics and traits is quite helpful. You do
  need to know how to _use_ closures. You also need to be familiar
  with the idioms of the current Rust
  #link(url_edition_guide)[edition].
]))

#let ln_mb2 = link("https://tech.microbit.org/hardware/")[Micro:Bit v2]
#let url_buy = "https://microbit.org/buy/"
#tr((
en: [
  Also, to follow this material you'll need:
]))

- #tr((
  en: [
    A #ln_mb2 (MB2) board.
  ]))

  #tr((
  en: [
    You can purchase this board from many suppliers, including Amazon and
    Ali Baba. You can get a #link(url_buy)[list] of
    suppliers directly from the BBC, the manufacturers of MB2.
  ]))

  #let (src, alt) = ("../assets/microbit-v2.jpg", "micro:bit")
  #if tgt == "html" {
    img(
      src,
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

  #tr((
  en: [
    There are several versions of the `V2` board available. While the
    material here was written for `V2.00`, things should work fine with
    with any `V2` board.
  ]))

- #tr((
  en: [
    A micro-B USB cable (nothing special --- you probably have many of
    these). This is required to power the micro:bit board when not on
    battery, and to communicate with it. Make sure that the cable supports
    data transfer, as some cables only support charging devices.
  ]))

  #let (src, alt) = ("../assets/usb-cable.jpg", "micro-B USB cable")
  #if tgt == "html" {
    img(
      src,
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

  #quote(block: true)[
  #tr((
  en: [
    *NOTE* Some micro:bit kits ship with such cables. USB cables
    used with other mobile devices should work, if they are micro-B and
    have the capability to transmit data.
  ]))
  ]

  #tr((
  en: [
    The official `micro:bit Go` kit provides both the USB cable and a
    nifty battery pack for powering the MB2 without USB.
  ]))

#quote(block: true)[
#tr((
en: [
  *FAQ*: Wait, why do I need this specific hardware?
]))
]

#tr((
en: [
  It makes my life and yours much easier.
]))

#tr((
en: [
  The material is much, much more approachable if we don't have to worry
  about hardware differences. Trust me on this one.
]))

#quote(block: true)[
#tr((
en: [
  *FAQ*: Can I follow this material with a different development
  board?
]))
]

#let ln_nrf_hal = link("https://docs.rs/nrf52833-hal")[`nrf52833-hal`]
#let ln_microbit_docs = link("https://docs.rs/microbit-v2")[`microbit-v2`]
#let url_awesome = "https://github.com/rust-embedded/awesome-embedded-rust"
#tr((
en: [
  Maybe? It depends mainly on two things: your previous experience with
  microcontrollers and/or whether a high level crate already exists for
  your development board somewhere. You probably want at least a HAL
  crate, like #ln_nrf_hal used
  here. You may prefer a board with a Board Support crate, like
  #ln_microbit_docs used here. If you
  intend to use a different microcontroller, you can look through
  #link(url_awesome)[Awesome Embedded Rust]
  or just search the web to find supported crates.
]))

#tr((
en: [
  With a different development board, this text loses most if not all its
  beginner friendliness and "easy to follow"-ness, in my opinion: you have
  been warned.
]))

#let url_quickstart = "https://rust-embedded.github.io/cortex-m-quickstart/cortex_m_quickstart/"
#tr((
en: [
  If you have a different Arm-based development board and you don't
  consider yourself a total beginner, you might consider starting with the
  #link(url_quickstart)[quickstart] project template.
]))
