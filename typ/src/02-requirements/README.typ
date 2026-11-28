#import "../../config.typ": *

#h1((
  en: [Hardware/knowledge requirements],
  ru: [Требования к оборудованию и знаниям],
))

#let url_edition_guide = "https://rust-lang-nursery.github.io/edition-guide/"
#tr(
en: [
  The primary knowledge requirement to read this book is to know
  _some_ Rust. It's hard for me to quantify _some_. Being
  familiar with the basics of generics and traits is quite helpful. You do
  need to know how to _use_ closures. You also need to be familiar
  with the idioms of the current Rust
  #link(url_edition_guide)[edition].
],
ru: [
  Главное требование к знаниям для чтения этой книги --- знать
  _некоторый_ Rust. Мне трудно точно определить, что такое
  «некоторый». Очень полезно быть знакомым с основами обобщённых типов
  (generics) и трейтов. Нужно уметь _пользоваться_ замыканиями
  (closures). Также желательно знать идиомы текущей
  #link(url_edition_guide)[редакции Rust].
])

#let ln_mb2 = link("https://tech.microbit.org/hardware/")[Micro:Bit v2]
#let url_buy = "https://microbit.org/buy/"
#tr(
en: [
  Also, to follow this material you'll need:
],
ru: [
  Также для работы с материалом понадобится:
])
- #tr(
  en: [
    A #ln_mb2 (MB2) board.
  ],
  ru: [
    Плата #link("https://tech.microbit.org/hardware/")[Micro:Bit v2] (MB2).
  ])

  #tr(
  en: [
    You can purchase this board from many suppliers, including Amazon and
    Ali Baba. You can get a #link(url_buy)[list] of
    suppliers directly from the BBC, the manufacturers of MB2.
  ],
  ru: [
    Эту плату можно купить у множества поставщиков, включая Amazon и Ali
    Baba. Список поставщиков можно получить непосредственно у BBC,
    производителя MB2: #link(url_buy)[список].
  ])

  #let (src, alt) = ("../assets/microbit-v2.jpg", "micro:bit")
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
    There are several versions of the `V2` board available. While the
    material here was written for `V2.00`, things should work fine with
    with any `V2` board.
  ],
  ru: [
    Существует несколько версий платы `V2`. Материал написан для `V2.00`,
    но с любой платой `V2` всё должно работать нормально.
  ])
- #tr(
  en: [
    A micro-B USB cable (nothing special --- you probably have many of
    these). This is required to power the micro:bit board when not on
    battery, and to communicate with it. Make sure that the cable supports
    data transfer, as some cables only support charging devices.
  ],
  ru: [
    Кабель micro-B USB (ничего особенного --- такие, скорее всего, у вас
    есть). Он нужен, чтобы питать micro:bit, когда тот не работает от
    батареи, и чтобы обмениваться с ним данными. Убедитесь, что кабель
    поддерживает передачу данных: некоторые кабели рассчитаны только на
    зарядку.
  ])

  #let (src, alt) = ("../assets/usb-cable.jpg", "micro-B USB cable")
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

  #quote(block: true)[
  #tr(
  en: [
    *NOTE* Some micro:bit kits ship with such cables. USB cables
    used with other mobile devices should work, if they are micro-B and
    have the capability to transmit data.
  ],
  ru: [
    *ПРИМЕЧАНИЕ* Некоторые наборы micro:bit комплектуются такими
    кабелями. Кабели от других мобильных устройств тоже подойдут, если они
    micro-B и умеют передавать данные.
  ])
  ]

  #tr(
  en: [
    The official `micro:bit Go` kit provides both the USB cable and a
    nifty battery pack for powering the MB2 without USB.
  ],
  ru: [
    Официальный набор `micro:bit Go` включает и USB-кабель, и удобный
    аккумуляторный блок для питания MB2 без USB.
  ])

#quote(block: true)[
#tr(
en: [
  *FAQ*: Wait, why do I need this specific hardware?
],
ru: [
  *FAQ*: Погодите, зачем нужно именно это оборудование?
])
]

#tr(
en: [
  It makes my life and yours much easier.
],
ru: [
  Так будет проще и мне, и вам.
])

#tr(
en: [
  The material is much, much more approachable if we don't have to worry
  about hardware differences. Trust me on this one.
],
ru: [
  Материал гораздо доступнее, если не нужно думать о различиях в
  оборудовании. Поверьте мне на слово.
])

#quote(block: true)[
#tr(
en: [
  *FAQ*: Can I follow this material with a different development
  board?
],
ru: [
  *FAQ*: Можно ли работать с этим материалом на другой отладочной
  плате?
])
]

#let ln_nrf_hal = link("https://docs.rs/nrf52833-hal")[`nrf52833-hal`]
#let ln_microbit_docs = link("https://docs.rs/microbit-v2")[`microbit-v2`]
#let url_awesome = "https://github.com/rust-embedded/awesome-embedded-rust"
#tr(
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
],
ru: [
  Возможно. Это зависит в основном от двух вещей: от вашего предыдущего
  опыта работы с микроконтроллерами и от того, есть ли для вашей
  отладочной платы готовый крейт верхнего уровня. Вам, вероятно,
  понадобится хотя бы крейт HAL, как #ln_nrf_hal, который
  используется здесь. Может оказаться удобнее плата с крейтом поддержки
  платы (BSP), как #ln_microbit_docs, который используется здесь.
  Если вы планируете использовать другой микроконтроллер, поискать
  поддерживаемые крейты можно в #link(url_awesome)[Awesome Embedded Rust]
  или просто в интернете.
])

#tr(
en: [
  With a different development board, this text loses most if not all its
  beginner friendliness and "easy to follow"-ness, in my opinion: you have
  been warned.
],
ru: [
  На мой взгляд, с другой отладочной платой этот текст потеряет большую
  часть своей дружелюбности к новичкам и простоты изложения, так что вы
  предупреждены.
])

#let url_quickstart = "https://rust-embedded.github.io/cortex-m-quickstart/cortex_m_quickstart/"
#tr(
en: [
  If you have a different Arm-based development board and you don't
  consider yourself a total beginner, you might consider starting with the
  #link(url_quickstart)[quickstart] project template.
],
ru: [
  Если у вас другая плата на базе Arm и вы не считаете себя полным
  новичком, стоит рассмотреть шаблон проекта #link(url_quickstart)[quickstart].
])
