#import "config.typ": *
#import "mdbook/lib.typ": book

#let sources = (
  "index": (
    part: "intro",
    content: include "src/README.typ",
    title: tr((
      en: [Introduction],
    )),
  ),
  "01-background/index": (
    content: include "src/01-background/README.typ",
    title: tr((
      en: [Background],
    )),
  ),
  "02-requirements/index": (
    content: include "src/02-requirements/README.typ",
    title: tr((
      en: [Hardware/knowledge requirements],
    )),
  ),
  "03-setup/index": (
    content: include "src/03-setup/README.typ",
    title: tr((
      en: [Setting up a development environment],
    )),
    sub: (
      "03-setup/linux": (
        content: include "src/03-setup/linux.typ",
        title: tr((
          en: [Linux],
        )),
      ),
      "03-setup/windows": (
        content: include "src/03-setup/windows.typ",
        title: tr((
          en: [Windows],
        )),
      ),
      "03-setup/macos": (
        content: include "src/03-setup/macos.typ",
        title: tr((
          en: [macOS],
        )),
      ),
      "03-setup/verify": (
        content: include "src/03-setup/verify.typ",
        title: tr((
          en: [Verify the installation],
        )),
      ),
      "03-setup/IDE": (
        content: include "src/03-setup/IDE.typ",
        title: tr((
          en: [Setting up your IDE],
        )),
      ),
    ),
  ),
  "04-meet-your-hardware/index": (
    content: include "src/04-meet-your-hardware/README.typ",
    title: tr((
      en: [Meet your hardware],
    )),
    sub: (
      "04-meet-your-hardware/microbit-v2": (
        content: include "src/04-meet-your-hardware/microbit-v2.typ",
        title: tr((
          en: [micro:bit v2],
        )),
      ),
      "04-meet-your-hardware/terminology": (
        content: include "src/04-meet-your-hardware/terminology.typ",
        title: tr((
          en: [Rust Embedded terminology],
        )),
      ),
    ),
  ),
  "05-meet-your-software/index": (
    content: include "src/05-meet-your-software/README.typ",
    title: tr((
      en: [Meet your software],
    )),
    sub: (
      "05-meet-your-software/embedded-setup": (
        content: include "src/05-meet-your-software/embedded-setup.typ",
        title: tr((
          en: [Embedded Setup],
        )),
      ),
      "05-meet-your-software/build-it": (
        content: include "src/05-meet-your-software/build-it.typ",
        title: tr((
          en: [Build it],
        )),
      ),
      "05-meet-your-software/flash-it": (
        content: include "src/05-meet-your-software/flash-it.typ",
        title: tr((
          en: [Flash it],
        )),
      ),
      "05-meet-your-software/debug-it": (
        content: include "src/05-meet-your-software/debug-it.typ",
        title: tr((
          en: [Build it],
        )),
      ),
      "05-meet-your-software/light-it-up": (
        content: include "src/05-meet-your-software/light-it-up.typ",
        title: tr((
          en: [Light it up],
        )),
      ),
    ),
  ),
  "06-hello-world/index": (
    content: include "src/06-hello-world/README.typ",
    title: tr((
      en: [Hello World],
    )),
    sub: (
      "06-hello-world/toggle-it": (
        content: include "src/06-hello-world/toggle-it.typ",
        title: tr((
          en: [Toggle it],
        )),
      ),
      "06-hello-world/spin-wait": (
        content: include "src/06-hello-world/spin-wait.typ",
        title: tr((
          en: [Spin wait],
        )),
      ),
      "06-hello-world/nop": (
        content: include "src/06-hello-world/nop.typ",
        title: tr((
          en: [NOP],
        )),
      ),
      "06-hello-world/timers": (
        content: include "src/06-hello-world/timers.typ",
        title: tr((
          en: [Timers],
        )),
      ),
      "06-hello-world/portability": (
        content: include "src/06-hello-world/portability.typ",
        title: tr((
          en: [Light it up],
        )),
      ),
      "06-hello-world/board-support-crate": (
        content: include "src/06-hello-world/board-support-crate.typ",
        title: tr((
          en: [Board support crate],
        )),
      ),
    ),
  ),
  "07-led-roulette/index": (
    content: include "src/07-led-roulette/README.typ",
    title: tr((
      en: [LED roulette],
    )),
    sub: (
      "07-led-roulette/the-challenge": (
        content: include "src/07-led-roulette/the-challenge.typ",
        title: tr((
          en: [The challenge],
        )),
      ),
      "07-led-roulette/my-solution": (
        content: include "src/07-led-roulette/my-solution.typ",
        title: tr((
          en: [My solution],
        )),
      ),
    ),
  ),
  "08-inputs-and-outputs/index": (
    content: include "src/08-inputs-and-outputs/README.typ",
    title: tr((
      en: [Inputs and Outputs],
    )),
    sub: (
      "08-inputs-and-outputs/polling": (
        content: include "src/08-inputs-and-outputs/polling.typ",
        title: tr((
          en: [Polling],
        )),
      ),
      "08-inputs-and-outputs/the-challenge": (
        content: include "src/08-inputs-and-outputs/the-challenge.typ",
        title: tr((
          en: [Turn signaller],
        )),
      ),
      "08-inputs-and-outputs/my-solution": (
        content: include "src/08-inputs-and-outputs/my-solution.typ",
        title: tr((
          en: [My solution],
        )),
      ),
      "08-inputs-and-outputs/polling-sucks": (
        content: include "src/08-inputs-and-outputs/polling-sucks.typ",
        title: tr((
          en: [Polling sucks, actually],
        )),
      ),
    ),
  ),
  "09-registers/index": (
    content: include "src/09-registers/README.typ",
    title: tr((
      en: [Registers],
    )),
    sub: (
      "09-registers/rtrm": (
        content: include "src/09-registers/rtrm.typ",
        title: tr((
          en: [RTRM],
        )),
      ),
      "09-registers/misoptimization": (
        content: include "src/09-registers/misoptimization.typ",
        title: tr((
          en: [(mis)Optimization],
        )),
      ),
      "09-registers/bad-address": (
        content: include "src/09-registers/bad-address.typ",
        title: tr((
          en: [`0xBAAAAAAD` address],
        )),
      ),
      "09-registers/spooky-action-at-a-distance": (
        content: include "src/09-registers/spooky-action-at-a-distance.typ",
        title: tr((
          en: [Spooky action at a distance],
        )),
      ),
      "09-registers/type-safe-manipulation": (
        content: include "src/09-registers/type-safe-manipulation.typ",
        title: tr((
          en: [Type safe manipulation],
        )),
      ),
    ),
  ),
  "10-serial-port/index": (
    content: include "src/10-serial-port/README.typ",
    title: tr((
      en: [Serial Port],
    )),
    sub: (
      "10-serial-port/nix-tooling": (
        content: include "src/10-serial-port/nix-tooling.typ",
        title: tr((
          en: [\*nix tooling],
        )),
      ),
      "10-serial-port/windows-tooling": (
        content: include "src/10-serial-port/windows-tooling.typ",
        title: tr((
          en: [Windows tooling],
        )),
      ),
      "10-serial-port/rs-232": (
        content: include "src/10-serial-port/rs-232.typ",
        title: tr((
          en: [RS-232],
        )),
      ),
    ),
  ),
  "11-uart/index": (
    content: include "src/11-uart/README.typ",
    title: tr((
      en: [UART],
    )),
    sub: (
      "11-uart/send-a-single-byte": (
        content: include "src/11-uart/send-a-single-byte.typ",
        title: tr((
          en: [Send a single byte],
        )),
      ),
      "11-uart/send-a-string": (
        content: include "src/11-uart/send-a-string.typ",
        title: tr((
          en: [Send a string],
        )),
      ),
      "11-uart/naive-approach-write": (
        content: include "src/11-uart/naive-approach-write.typ",
        title: tr((
          en: [Naive approach and `write!`],
        )),
      ),
      "11-uart/receive-a-single-byte": (
        content: include "src/11-uart/receive-a-single-byte.typ",
        title: tr((
          en: [Receive a single byte],
        )),
      ),
      "11-uart/echo-server": (
        content: include "src/11-uart/echo-server.typ",
        title: tr((
          en: [Reverse a string],
        )),
      ),
      "11-uart/reverse-a-string": (
        content: include "src/11-uart/reverse-a-string.typ",
        title: tr((
          en: [Reverse a string],
        )),
      ),
      "11-uart/my-solution": (
        content: include "src/11-uart/my-solution.typ",
        title: tr((
          en: [My solution],
        )),
      ),
    ),
  ),
  "12-i2c/index": (
    content: include "src/12-i2c/README.typ",
    title: tr((
      en: [I2C],
    )),
    sub: (
      "12-i2c/the-general-protocol": (
        content: include "src/12-i2c/the-general-protocol.typ",
        title: tr((
          en: [The general protocol],
        )),
      ),
      "12-i2c/lsm303agr": (
        content: include "src/12-i2c/lsm303agr.typ",
        title: tr((
          en: [LSM303AGR],
        )),
      ),
      "12-i2c/read-a-single-register": (
        content: include "src/12-i2c/read-a-single-register.typ",
        title: tr((
          en: [Read a single register],
        )),
      ),
      "12-i2c/using-a-driver": (
        content: include "src/12-i2c/using-a-driver.typ",
        title: tr((
          en: [Using a driver],
        )),
      ),
      "12-i2c/the-challenge": (
        content: include "src/12-i2c/the-challenge.typ",
        title: tr((
          en: [The challenge],
        )),
      ),
      "12-i2c/my-solution": (
        content: include "src/12-i2c/my-solution.typ",
        title: tr((
          en: [My solution],
        )),
      ),
    ),
  ),
  "13-led-compass/index": (
    content: include "src/13-led-compass/README.typ",
    title: tr((
      en: [LED compass],
    )),
    sub: (
      "13-led-compass/magnitude": (
        content: include "src/13-led-compass/magnitude.typ",
        title: tr((
          en: [Magnitude],
        )),
      ),
      "13-led-compass/the-challenge": (
        content: include "src/13-led-compass/the-challenge.typ",
        title: tr((
          en: [The challenge],
        )),
      ),
      "13-led-compass/my-solution": (
        content: include "src/13-led-compass/my-solution.typ",
        title: tr((
          en: [My solution],
        )),
      ),
    ),
  ),
  "14-punch-o-meter/index": (
    content: include "src/14-punch-o-meter/README.typ",
    title: tr((
      en: [Punch-o-meter],
    )),
    sub: (
      "14-punch-o-meter/gravity-is-up": (
        content: include "src/14-punch-o-meter/gravity-is-up.typ",
        title: tr((
          en: [Gravity is up?],
        )),
      ),
      "14-punch-o-meter/the-challenge": (
        content: include "src/14-punch-o-meter/the-challenge.typ",
        title: tr((
          en: [The challenge],
        )),
      ),
      "14-punch-o-meter/my-solution": (
        content: include "src/14-punch-o-meter/my-solution.typ",
        title: tr((
          en: [My solution],
        )),
      ),
    ),
  ),
  "15-interrupts/index": (
    content: include "src/15-interrupts/README.typ",
    title: tr((
      en: [Interrupts],
    )),
    sub: (
      "15-interrupts/nvic-and-interrupt-priority": (
        content: include "src/15-interrupts/nvic-and-interrupt-priority.typ",
        title: tr((
          en: [NVIC and interrupt priority],
        )),
      ),
      "15-interrupts/sharing-data-with-globals": (
        content: include "src/15-interrupts/sharing-data-with-globals.typ",
        title: tr((
          en: [Sharing data with globals],
        )),
      ),
      "15-interrupts/debouncing": (
        content: include "src/15-interrupts/debouncing.typ",
        title: tr((
          en: [Debouncing],
        )),
      ),
      "15-interrupts/waiting-to-be-interrupted": (
        content: include "src/15-interrupts/waiting-to-be-interrupted.typ",
        title: tr((
          en: [Waiting to be interrupted],
        )),
      ),
      "15-interrupts/the-mb2-speaker": (
        content: include "src/15-interrupts/the-mb2-speaker.typ",
        title: tr((
          en: [The MB2 speaker],
        )),
      ),
      "15-interrupts/the-challenge": (
        content: include "src/15-interrupts/the-challenge.typ",
        title: tr((
          en: [The challenge],
        )),
      ),
      "15-interrupts/my-solution": (
        content: include "src/15-interrupts/my-solution.typ",
        title: tr((
          en: [My solution],
        )),
      ),
      "15-interrupts/addendum-pwm": (
        content: include "src/15-interrupts/addendum-pwm.typ",
        title: tr((
          en: [Addendum: PWM],
        )),
      ),
    ),
  ),
  "16-snake-game/index": (
    content: include "src/16-snake-game/README.typ",
    title: tr((
      en: [Snake game],
    )),
    sub: (
      "16-snake-game/game-logic": (
        content: include "src/16-snake-game/game-logic.typ",
        title: tr((
          en: [Game logic],
        )),
      ),
      "16-snake-game/controls": (
        content: include "src/16-snake-game/controls.typ",
        title: tr((
          en: [Controls],
        )),
      ),
      "16-snake-game/nonblocking-display": (
        content: include "src/16-snake-game/nonblocking-display.typ",
        title: tr((
          en: [Non-blocking display],
        )),
      ),
      "16-snake-game/final-assembly": (
        content: include "src/16-snake-game/final-assembly.typ",
        title: tr((
          en: [Final assembly],
        )),
      ),
    ),
  ),
  /*"17-async-io-the-future/index": (
    content: include "src/17-async-io-the-future/README.typ",
    title: tr((
      en: [Async IO: The future],
    )),
    sub: (
      "17-async-io-the-future/timer": (
        content: include "src/17-async-io-the-future/timer.typ",
        title: tr((
          en: [Timer],
        )),
      ),
      "17-async-io-the-future/serial": (
        content: include "src/17-async-io-the-future/serial.typ",
        title: tr((
          en: [Serial],
        )),
      ),
      "17-async-io-the-future/the-challenge": (
        content: include "src/17-async-io-the-future/the-challenge.typ",
        title: tr((
          en: [The challenge],
        )),
      ),
      "17-async-io-the-future/my-solution": (
        content: include "src/17-async-io-the-future/my-solution.typ",
        title: tr((
          en: [My solution],
        )),
      ),
      "17-async-io-the-future/another-challenge": (
        content: include "src/17-async-io-the-future/another-challenge.typ",
        title: tr((
          en: [Another challenge],
        )),
      ),
      "17-async-io-the-future/my-other-solution": (
        content: include "src/17-async-io-the-future/my-other-solution.typ",
        title: tr((
          en: [My other solution],
        )),
      ),
      "17-async-io-the-future/more-challenges": (
        content: include "src/17-async-io-the-future/more-challenges.typ",
        title: tr((
          en: [More challenges],
        )),
      ),
    ),
  ),*/
  "explore": (
    part: "outro",
    content: include "src/explore.typ",
    title: tr((
      en: [What's left for you to explore],
    )),
  ),
  "appendix/1-general-troubleshooting/index": (
    part: "appendix",
    content: include "src/appendix/1-general-troubleshooting/README.typ",
    title: tr((
      en: [General troubleshooting],
    )),
  ),
  "appendix/2-how-to-use-gdb/index": (
    part: "appendix",
    content: include "src/appendix/2-how-to-use-gdb/README.typ",
    title: tr((
      en: [How to use GDB],
    )),
  ),
  "appendix/3-mag-calibration/index": (
    part: "appendix",
    content: include "src/appendix/3-mag-calibration/README.typ",
    title: tr((
      en: [Magnetometer calibration],
    )),
  ),
  "appendix/4-licenses-and-attribution/index": (
    part: "appendix",
    content: include "src/appendix/4-licenses-and-attribution/README.typ",
    title: tr((
      en: [Licenses and attribution],
    )),
  ),
)

#if tgt == "html" {
  let read = read.with(encoding: none)
  asset("assets/Atan2_60.svg", read("src/assets/Atan2_60.svg"))
  asset("assets/custom.css", read("src/assets/custom.css"))
  asset("assets/DB-25_male.jpg", read("src/assets/DB-25_male.jpg"))
  asset("assets/epub-link.js", read("src/assets/epub-link.js"))
  asset("assets/gdb-layout-asm.png", read("src/assets/gdb-layout-asm.png"))
  asset("assets/gdb-layout-src.png", read("src/assets/gdb-layout-src.png"))
  asset("assets/I2C_controller-target.svg", read("src/assets/I2C_controller-target.svg"))
  asset("assets/LED_circuit.svg", read("src/assets/LED_circuit.svg"))
  asset("assets/mb2-axes.svg", read("src/assets/mb2-axes.svg"))
  asset("assets/mb2-punch-axis.svg", read("src/assets/mb2-punch-axis.svg"))
  asset("assets/microbit-v2.jpg", read("src/assets/microbit-v2.jpg"))
  asset("assets/minicom.png", read("src/assets/minicom.png"))
  asset("assets/putty-console.png", read("src/assets/putty-console.png"))
  asset("assets/putty-settings.png", read("src/assets/putty-settings.png"))
  asset("assets/roulette_fast.mp4", read("src/assets/roulette_fast.mp4"))
  asset("assets/roulette_slow.mp4", read("src/assets/roulette_slow.mp4"))
  asset("assets/Serial_port.jpg", read("src/assets/Serial_port.jpg"))
  asset("assets/serial-proto.svg", read("src/assets/serial-proto.svg"))
  asset("assets/serial.svg", read("src/assets/serial.svg"))
  asset("assets/speaker.svg", read("src/assets/speaker.svg"))
  asset("assets/UART_to_USB_adapter.jpg", read("src/assets/UART_to_USB_adapter.jpg"))
  asset("assets/usb-cable.jpg", read("src/assets/usb-cable.jpg"))
  asset("appendix/4-licenses-and-attribution/LICENSE-APACHE", read("src/appendix/4-licenses-and-attribution/LICENSE-APACHE"))
  asset("appendix/4-licenses-and-attribution/LICENSE-CC-BY", read("src/appendix/4-licenses-and-attribution/LICENSE-CC-BY"))
  asset("appendix/4-licenses-and-attribution/LICENSE-MIT", read("src/appendix/4-licenses-and-attribution/LICENSE-MIT"))

}

#let book_cfg = toml("book.toml")
#book(
  tgt,
  sources,
  lang,
  languages,
  book_title: book_cfg.book.title,
  git: book_cfg.output.html.git-repository-url,
)
