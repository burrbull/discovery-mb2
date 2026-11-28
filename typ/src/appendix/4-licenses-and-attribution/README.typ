#import "../../../config.typ": *

#h1((en: [Licenses and Attribution]))

= #tr((
  en: [Licenses],
))

#let ln_cc_by = link("LICENSE-CC-BY")
The documentation is licensed under
- Creative Commons Attribution 4.0 License (#ln_cc_by or
  https:/\/creativecommons.org/licenses/by/4.0/legalcode)

#let ln_apache = link("LICENSE-APACHE")
#let ln_mit = link("LICENSE-MIT")
And the source code is licensed under either of
- Apache License, Version 2.0 (#ln_apache or
  http:/\/www.apache.org/licenses/LICENSE-2.0)
- MIT License (#ln_mit or https:/\/opensource.org/licenses/MIT)

at your option.

= #tr((
  en: [Wikimedia Commons Images],
))

The following images from Wikimedia Commons are included in this book:

#figure(
  kind: table,
  table(
    columns: (25%, 25%, 25%, 25%),
    align: (auto,auto,auto,auto,),
    table.header([Image], [Author], [License], [Source],),
    table.hline(),
    [DB-25\_male.jpg], [Jacq54], [CC BY-SA
    4.0], [#link("https://commons.wikimedia.org/wiki/File:DB-25_male.jpg")[Source]],
    [Serial\_port.jpg], [Duncan Lithgow], [Public
    Domain], [#link("https://commons.wikimedia.org/wiki/File:Serial_port.jpg")[Source]],
    [UART\_to\_USB\_adapter.jpg], [Sunmist], [CC0
    1.0], [#link("https://commons.wikimedia.org/wiki/File:UART_to_USB_adapter.jpg")[Source]],
    [LED\_circuit.svg], [Dmccreary / StevenBell], [CC BY-SA
    2.5], [#link("https://commons.wikimedia.org/wiki/File:LED_circuit.svg")[Source]],
    [I2C\_controller-target.svg], [Tim Mathias], [CC BY-SA
    4.0], [#link("https://commons.wikimedia.org/wiki/File:I2C_controller-target.svg")[Source]],
    [Atan2\_60.svg], [Dmcq], [CC BY-SA
    3.0], [#link("https://commons.wikimedia.org/wiki/File:Atan2_60.svg")[Source]],
  )
)
