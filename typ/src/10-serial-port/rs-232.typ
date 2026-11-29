#import "../../config.typ": *

= #tr(
  en: [RS-232],
)

#tr(
en: [
  This is for sure an optional section, but you might find it useful to
  know this stuff when talking with folks about serial in the future.
])

#let url_rs232 = "https://en.wikipedia.org/wiki/RS-232"
#let url_rs232_spec = "https://store.accuristech.com/standards/tia-rs-232?product_id=2591953"
#tr(
en: [
  The earliest standard serial ports I am aware of were around 1960, when
  a standard called #link(url_rs232)[RS-232]
  (Revised Standard 232; there does not appear to be an "unrevised"
  version of this standard). It would be interesting to look at the
  #link(url_rs232_spec)[RS-232 Standard]:
  if you have US\$65 lying around you are itching to give to the
  Telecommunications Industry Association, by all means go for it.
  (Industry associations tend to completely miss the concept of "shame".
  Sigh.)
])

#tr(
en: [
  RS-232 was a way to hook Data Communications Equipment (DCE; a MODEM) to
  Data Terminal Equipment (DTE; a terminal) using just one wire to send
  data in each direction: the protocol used for data is described
  elsewhere in this chapter. Data rates were adjustable: it was typical to
  use the data rate of a MODEM when one was connected, so "standard"
  RS-232 rates tended to also be "standard" MODEM rates --- 300bps,
  600bps, 1200bps, 2400bps, 9600bps etc.
])

#tr(
en: [
  RS-232 also supported some other wires to do hardware "handshaking"
  (each end could signal that it was not taking data right now because it
  was busy) and various phone functions ("Is the phone ringing?", "Take
  the phone off hook", etc). RS-232 used a 25-pin "D" connector;
  signalling voltages were -12V for high and +12V for low, an old phone
  company standard.
])

#let (src, alt) = ("../assets/DB-25_male.jpg", "Standard serial port connector DB-25")
#link("https://commons.wikimedia.org/wiki/File:DB-25_male.jpg", if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
    height: 240,
  )
} else {
  figure(
    image(
      src,
      height: 13.6em,
    ),
    caption: alt,
  )
})

#tr(
en: [
  When computers got into the mix, RS-232 became awkward. Big computers
  tended to be wired as DCE to talk to terminals, microcomputers tended to
  be wired DTE to talk to modems.
])

#tr(
en: [
  The IBM-PC AT popularized a smaller 9-pin connector (DE-9, often
  referred to as DB-9) version of the RS-232 port.
])

#let (src, alt) = ("../assets/Serial_port.jpg", "Standard serial port connector DE-9")
#link("https://commons.wikimedia.org/wiki/File:Serial_port.jpg", if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
    height: 240,
  )
} else {
  figure(
    image(
      src,
      height: 13.6em,
    ),
    caption: alt,
  )
})

#tr(
en: [
  Eventually, it became common to drop most or all of the out-of-band
  wires on serial ports, reducing them to a 3-wire interface
  (transmit-receive-ground). It also became common for 0V/+5V and later
  0V/+3.3V to be the signaling levels, to avoid "weird" voltages and
  interface issues.
])

#tr(
en: [
  Microsoft deliberately designed USB as a standard to replace RS-232;
  with its clunky wiring, various connectors, various voltages and
  transmit rates, it was far too difficult for the
  least-common-denominator consumer to use to connect devices to their PC.
  Because most MODEMs were still RS-232 at the time USB came out,
  Microsoft designed a USB "device class", CDC-ACM, specifically to talk
  to RS-232 adapters used with these MODEMs.
])
