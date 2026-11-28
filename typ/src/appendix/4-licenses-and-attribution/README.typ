#import "../../../config.typ": *

#h1((
  en: [Licenses and Attribution]))

= #tr(
  en: [Licenses],
)

#let ln_cc_by = link(root_prefix + "../../assets/LICENSE-CC-BY")[LICENSE-CC-BY]
#let ln_cc_by2 = link("https://creativecommons.org/licenses/by/4.0/legalcode")
#tr(
en: [
  The documentation is licensed under
  - Creative Commons Attribution 4.0 License (#ln_cc_by or #ln_cc_by2)
])

#let ln_apache = link(root_prefix + "../../assets/LICENSE-APACHE")[LICENSE-APACHE]
#let ln_apache2 = link("http://www.apache.org/licenses/LICENSE-2.0")
#let ln_mit = link(root_prefix + "../../assets/LICENSE-MIT")[LICENSE-MIT]
#let ln_mit2 = link("https://opensource.org/licenses/MIT")
#tr(
en: [
  And the source code is licensed under either of
  - Apache License, Version 2.0 (#ln_apache or #ln_apache2)
  - MIT License (#ln_mit or #ln_mit2)
  at your option.
])

= #tr(
  en: [Wikimedia Commons Images],
)

#tr(
en: [
  The following images from Wikimedia Commons are included in this book:
])

#let _source_ = tr(
  en: [Source],
)
#figure(
  kind: table,
  table(
    columns: (25%, 25%, 25%, 25%),
    align: (auto,auto,auto,auto,),
    table.header([Image], [Author], [License], [#_source_],),
    table.hline(),
    [DB-25\_male.jpg], [Jacq54], [CC BY-SA
    4.0], [#link("https://commons.wikimedia.org/wiki/File:DB-25_male.jpg")[#_source_]],
    [Serial\_port.jpg], [Duncan Lithgow], [Public
    Domain], [#link("https://commons.wikimedia.org/wiki/File:Serial_port.jpg")[#_source_]],
    [UART\_to\_USB\_adapter.jpg], [Sunmist], [CC0
    1.0], [#link("https://commons.wikimedia.org/wiki/File:UART_to_USB_adapter.jpg")[#_source_]],
    [LED\_circuit.svg], [Dmccreary / StevenBell], [CC BY-SA
    2.5], [#link("https://commons.wikimedia.org/wiki/File:LED_circuit.svg")[#_source_]],
    [I2C\_controller-target.svg], [Tim Mathias], [CC BY-SA
    4.0], [#link("https://commons.wikimedia.org/wiki/File:I2C_controller-target.svg")[#_source_]],
    [Atan2\_60.svg], [Dmcq], [CC BY-SA
    3.0], [#link("https://commons.wikimedia.org/wiki/File:Atan2_60.svg")[#_source_]],
  )
)
