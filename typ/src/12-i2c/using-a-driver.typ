#import "../../config.typ": *

#h1((en: [Using a driver]),
  offset: whole
)

#let ln_lsm303 = link("https://crates.io/crates/lsm303agr")[`lsm303agr`]
#tr((
en: [
  As we already discussed in chapter 5 `embedded-hal` provides
  abstractions which can be used to write platform independent code that
  can interact with hardware. In fact all the methods we have used to
  interact with hardware in chapter
  #link(<led-roulette>)[LED roulette] and up until now in
  this chapter were from traits, defined by `embedded-hal`. Now we'll make
  actual use of the traits `embedded-hal` provides for the first time.
]))

#tr((
en: [
  It would be pointless to implement a driver for our LSM303AGR for every
  platform embedded Rust supports (and new ones that might eventually pop
  up). To avoid this a driver can be written that consumes generic types
  that implement `embedded-hal` traits in order to provide a platform
  agnostic version of a driver. Luckily for us this has already been done
  in the #ln_lsm303 crate.
  Hence reading the actual accelerometer and magnetometer values will now
  be basically a plug and play experience (plus reading a bit of
  documentation). In fact the `crates.io` page already provides us with
  everything we need to know in order to read accelerometer data but using
  a Raspberry Pi. We'll just have to adapt it to our chip:
]))

#tr((
en: [
  Take a look at the linked page for the Raspberry Pi Linux sample code.
]))

#let ln_hal_i2c = link("https://docs.rs/embedded-hal/0.2.6/embedded_hal/blocking/i2c/index.html")[`embedded_hal::blocking::i2c`]
#tr((
en: [
  Because we already know how to create an instance of an object that
  implements the #ln_hal_i2c
  traits from the #link(<i2c-read-a-single-register>)[previous page],
  adapting the sample code is straightforward (`examples/show-accel.rs`):
]))

#insert-code(read("examples/show-accel.rs"))

#tr((
en: [
  Just like the last snippet you should just be able to try this out like
  this:
]))

```console
$ cargo embed --example show-accel
```

#tr((
en: [
  Furthermore if you (physically) move around your micro:bit a little you
  should see the acceleration numbers that are being printed change.
]))
