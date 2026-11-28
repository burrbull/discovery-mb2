#import "../config.typ": *

#h1((
  en: [What's left for you to explore],
  ru: [Что вам осталось исследовать],
), offset: whole)

#tr(
en: [
  We have barely scratched the surface! There's lots of stuff left for you
  to explore.
],
ru: [
  Мы едва затронули поверхность! Вам предстоит исследовать ещё многое.
])

#quote(block: true)[
#tr(
en: [
  *NOTE*: If you're reading this, and you'd like to help add
  examples or exercises to the Discovery book for any of the items below,
  or any other relevant embedded topics, we'd love to have your help!
],
ru: [
  *ПРИМЕЧАНИЕ*: Если вы читаете это и хотите помочь добавить в
  книгу Discovery примеры или упражнения по любой из тем ниже или по
  другим важным темам встраиваемых систем, мы будем рады вашей помощи!
])

#let url_new_issue = "https://github.com/rust-embedded/discovery-mb2/issues/new"
#tr(
en: [
  Please #link(url_new_issue)[open an issue]
  if you would like to help, but need assistance or mentoring for how to
  contribute this to the book, or open a Pull Request adding the
  information!
],
ru: [
  Если хотите помочь, но нужна помощь или наставничество в том, как внести
  это в книгу, пожалуйста, #link(url_new_issue)[откройте issue],
  либо откройте Pull Request с добавлением материала!
])
]

= #tr(
  en: [More of the MB2],
  ru: [Ещё о MB2],
)

#tr(
en: [
  We touched most of the hardware on the MB2 in the course of this book.
  That said, there's still a few MB2 topics left to explore.
],
ru: [
  В ходе этой книги мы затронули большую часть аппаратного обеспечения
  MB2. Тем не менее несколько тем, связанных с MB2, остаются
  неисследованными.
])

= #tr(
  en: [Direct Memory Access (DMA).],
  ru: [Прямой доступ к памяти (DMA)],
)

#tr(
en: [
  Some peripherals have DMA, a kind of _asynchronous_ `memcpy` that
  allows the peripheral to move data into or out of memory without the CPU
  being involved.
],
ru: [
  У некоторых периферийных устройств есть DMA --- что-то вроде
  _асинхронного_ `memcpy`, которое позволяет периферии перемещать
  данные в память и из неё без участия процессора.
])

#tr(
en: [
  If you are working with a micro:bit v2 you have actually already used
  DMA: the HAL does this for you with the UARTE and TWIM peripherals. A
  DMA peripheral can be used to perform bulk transfers of data: either
  from RAM to RAM, from a peripheral like a UARTE, to RAM, or from RAM to
  a peripheral. You can schedule a DMA transfer --- for example "read 256
  bytes from UARTE into this buffer" --- and leave it running in the
  background. You can check some register later to see if the transfer has
  completed, or you can ask to receive an interrupt when the transfer
  completes. Thus, you can schedule the DMA transfer and do other work
  while the transfer is ongoing.
],
ru: [
  Если вы работаете с micro:bit v2, то DMA вы уже использовали: HAL делает
  это за вас для периферий UARTE и TWIM. Периферия DMA может выполнять
  массовые передачи данных: из RAM в RAM, из периферии вроде UARTE в RAM
  или из RAM в периферию. Можно запланировать передачу DMA --- например,
  «прочитать 256 байт из UARTE в этот буфер» --- и оставить её работать в
  фоне. Позже можно проверить некоторый регистр, чтобы узнать, завершилась
  ли передача, или запросить прерывание по её завершении. Так что вы
  можете запланировать передачу DMA и заниматься другой работой, пока она
  выполняется.
])

#tr(
en: [
  The details of low-level DMA can be a bit tricky. We hope to add a
  chapter covering this topic in the near future.
],
ru: [
  Детали низкоуровневого DMA могут быть немного хитрыми. Надеемся в
  ближайшее время добавить главу, посвящённую этой теме.
])

#let url_hal_pwm = "https://docs.rs/embedded-hal/latest/embedded_hal/pwm/index.html"
#tr(
en: [
  There are some abstraction for working with PWM in the `embedded-hal`
  #link(url_hal_pwm)[`pwm` module]
  and you will find implementations of these traits in `nrf52833-hal`.
],
ru: [
  Для работы с ШИМ (PWM) есть некоторые абстракции в
  #link(url_hal_pwm)[модуле `pwm`]
  `embedded-hal`, а реализации этих трейтов вы найдёте в `nrf52833-hal`.
])

= #tr(
  en: [Digital inputs and outputs],
  ru: [Цифровые входы и выходы],
)

#tr(
en: [
  We have used the microcontroller pins as digital outputs, to drive LEDs.
  When building our snake game, we also caught a glimpse of how these pins
  can be configured as digital inputs. As digital inputs, these pins can
  read the binary state of switches (on/off) or buttons (pressed/not
  pressed).
],
ru: [
  Мы использовали выводы микроконтроллера как цифровые выходы для
  управления светодиодами. При создании игры «Змейка» мы также увидели,
  как эти выводы можно настроить как цифровые входы. Как цифровые входы
  они могут считывать двоичное состояние переключателей (вкл/выкл) или
  кнопок (нажата/не нажата).
])

#let url_hal_digital = "https://docs.rs/embedded-hal/latest/embedded_hal/digital/index.html"
#tr(
en: [
  Digital inputs and outputs are abstracted within the `embedded-hal`
  #link(url_hal_digital)[`digital` module]
  and [`nrf52833-hal`] does have an implementation for them.
],
ru: [
  Цифровые входы и выходы абстрагированы в
  #link(url_hal_digital)[модуле `digital`]
  `embedded-hal`, а у [`nrf52833-hal`] для них есть реализация.
])

#tr(
en: [
  (_spoilers_ reading the binary state of switches / buttons is not
  as straightforward as it sounds \;-) )
],
ru: [
  (_спойлер_: считывание двоичного состояния переключателей и кнопок
  --- не так просто, как кажется \;-) )
])

= #tr(
  en: [Analog-to-Digital Converters (ADC)],
  ru: [Аналого-цифровые преобразователи (АЦП, ADC)],
)

#tr(
en: [
  There are a lot of digital sensors out there. You can use a protocol
  like I2C and SPI to read them. But analog sensors also exist! These
  sensors just output a reading to the CPU of the voltage they are sensing
  at an ADC input pin.
],
ru: [
  Цифровых датчиков существует очень много. Их можно читать по протоколам
  вроде I2C и SPI. Но есть и аналоговые датчики! Такие датчики просто
  выдают значение напряжения, которое они измеряют, на вход АЦП
  процессора.
])

#tr(
en: [
  The ADC peripheral can thus be used to measure an "analog" voltage level
  --- for example, `1.25` Volts --- as a "digital" number --- for example,
  `24824` --- that the processor can use in its calculations.
],
ru: [
  Периферия АЦП позволяет измерить «аналоговый» уровень напряжения ---
  например, 1,25 В --- и получить «цифровое» число --- например, `24824`
  --- которое процессор может использовать в вычислениях.
])

#let url_issue377 = "https://github.com/rust-embedded/embedded-hal/issues/377"
#tr(
en: [
  There were generic ADC traits in `embedded-hal`, but they were removed
  for `embedded-hal` 1.0: see #link(url_issue377)[issue \#377].
  The `nrf52833-hal` crate provides a nice interface to the specific ADC
  built into the nRF52833.
],
ru: [
  Раньше в `embedded-hal` были обобщённые трейты для АЦП, но для
  `embedded-hal` 1.0 их убрали: см. #link(url_issue377)[issue \#377].
  Крейт `nrf52833-hal` предоставляет удобный интерфейс к АЦП, встроенному
  в nRF52833.
])

= #tr(
  en: [Digital-to-Analog Converters (DAC)],
  ru: [Цифро-аналоговые преобразователи (ЦАП, DAC)],
)

#tr(
en: [
  As you might expect a DAC is exactly the opposite of ADC. You can write
  some digital number into a register to produce a specific voltage on
  some analog output pin. When this analog output pin is connected to some
  appropriate electronics and the register is written to quickly with the
  right values you can do things like produce sounds or music.
],
ru: [
  Как и следовало ожидать, ЦАП --- это ровно обратное АЦП. Можно записать
  цифровое число в регистр, чтобы получить определённое напряжение на
  каком-нибудь аналоговом выходе. Если этот аналоговый выход подключён к
  подходящей электронике, а регистр быстро записывается правильными
  значениями, можно, например, воспроизводить звуки или музыку.
])

#tr(
en: [
  Neither the nRF52833 nor the MB2 board has a dedicated DAC. One
  typically gets a kind of DAC effect by outputting PWM and using a bit of
  electronics on the output (RC filter) to "smooth" out the PWM waveform.
],
ru: [
  Ни у nRF52833, ни у платы MB2 нет отдельного ЦАП. Обычно эффект ЦАП
  получают, выводя ШИМ и используя немного электроники на выходе
  (RC-фильтр), чтобы «сгладить» форму ШИМ-сигнала.
])

= #tr(
  en: [Real Time Clock],
  ru: [Часы реального времени (RTC)],
)

#tr(
en: [
  A Real-Time Clock peripheral keeps track of time under its own power,
  usually in "human format": seconds, minutes, hours, days, months and
  years. Some Real-Time Clocks even handle leap years and Daylight Saving
  Time automatically.
],
ru: [
  Периферия часов реального времени (Real-Time Clock) ведёт отсчёт времени
  от собственного питания, обычно в «человеческом формате»: секунды,
  минуты, часы, дни, месяцы и годы. Некоторые часы реального времени даже
  автоматически учитывают високосные годы и переход на летнее время.
])

#tr(
en: [
  Neither the nRF52833 nor the MB2 board contains a Real-Time Clock. The
  nRF52833 does contain "Real-Time Counter" (RTC), a low-frequency ticking
  clock that is supported by `nrf52833-hal`. This counter can be dedicated
  to serve as a synthesized real-time clock. The key requirement, of
  course, is to keep the RTC peripheral powered even when the MB2 is not
  in use. While the MB2 does not have an on-board battery, the RTC should
  be able to run for a long time (possibly years) with a battery plugged
  into the battery port on the MB2 (for example, the battery pack provided
  with the micro::bit Go kit).
],
ru: [
  Ни nRF52833, ни плата MB2 не содержат часов реального времени. В
  nRF52833 есть «Real-Time Counter» (RTC) --- низкочастотный тактовый
  счётчик, который поддерживается `nrf52833-hal`. Этот счётчик можно
  использовать как синтезированные часы реального времени. Ключевое
  требование --- конечно, поддерживать питание периферии RTC даже тогда,
  когда MB2 не используется. Встроенной батареи у MB2 нет, но RTC может
  работать очень долго (возможно, годами), если подключить батарею к
  батарейному разъёму MB2 (например, к аккумуляторному блоку из набора
  micro:bit Go).
])

= #tr(
  en: [Other communication protocols],
  ru: [Другие протоколы связи],
)

#let url_hal_spi = "https://docs.rs/embedded-hal/0.2.6/embedded_hal/spi/index.html"
#let ln_smoltcp = link("https://github.com/smoltcp-rs/smoltcp")[`smoltcp`]
#let ln_usb_device = link("https://github.com/mvirkkunen/usb-device")[`usb-device`]
#let ln_embassy = link("https://embassy.dev")[Embassy]
#let ln_trouble = link("https://crates.io/crates/trouble-host")[`TrouBLE`]
#tr(
en: [
  - SPI: The "Serial Peripheral Interface" is a high-speed communications
    interface similar in some ways to I2C. SPI is abstracted within the
    #link(url_hal_spi)[`embedded-hal` `spi` module]
    and implemented by [`nrf52-hal`].
  - I2S: The "Inter-IC Sound" protocol is a variant of I2C customized for
    audio transmission. I2S is currently not abstracted within
    `embedded-hal`, but is implemented by [`nrf52-hal`].
  - Ethernet: there does exist a small TCP/IP stack named
    #ln_smoltcp which is implemented for some chips.
    The MB2 does not have an Ethernet peripheral
  - USB: there is some experimental work on this, for example with the
    #ln_usb_device crate.
    For the MB2, the USB port is managed by the interface MCU rather than
    the host MCU, making it difficult to do custom USB things.
  - Bluetooth: the `nrf-softdevice` wrapper provided by the
    #ln_embassy MB2 runtime is probably the easiest entry into MB2 Bluetooth.
    Embassy also sports the Rust-native #ln_trouble BLE host crate.
  - CAN, SMBUS, IrDA, etc: All kinds of specialty interfaces exist in the
    world; Rust sometimes has support for them. Please investigate the
    current situation for the interface you need
],
ru: [
  - SPI: «Serial Peripheral Interface» --- высокоскоростной интерфейс
    связи, в чём-то похожий на I2C. SPI абстрагирован в
    #link(url_hal_spi)[модуле `spi` крейта `embedded-hal`]
    и реализован в [`nrf52-hal`].
  - I2S: протокол «Inter-IC Sound» --- вариант I2C, адаптированный для
    передачи звука. Сейчас I2S не абстрагирован в `embedded-hal`, но
    реализован в [`nrf52-hal`].
  - Ethernet: существует небольшой стек TCP/IP под названием #ln_smoltcp,
    который реализован для некоторых чипов. У MB2 нет периферии Ethernet.
  - USB: есть некоторые экспериментальные наработки, например с крейтом
    #ln_usb_device. У MB2 USB-порт обслуживается интерфейсным MCU,
    а не основным, поэтому делать собственные USB-устройства трудно.
  - Bluetooth: обёртка `nrf-softdevice`, которую предоставляет рантайм
    #ln_embassy для MB2, вероятно, самый простой
    способ начать работать с Bluetooth на MB2. У Embassy также есть
    нативный для Rust BLE-хост-крейт #ln_trouble.
  - CAN, SMBUS, IrDA и т. д.: в мире существуют всевозможные
    специализированные интерфейсы, и поддержка некоторых из них в Rust
    есть. Поинтересуйтесь текущим состоянием дел для нужного вам
    интерфейса.
])

#tr(
en: [
  Different applications use different communication protocols. User
  facing applications usually have a USB connector because USB is a
  ubiquitous protocol in PCs and smartphones. Whereas inside cars you'll
  find plenty of CAN buses. Some digital sensors use SPI, I2C or SMBUS.
],
ru: [
  Разные приложения используют разные протоколы связи. Пользовательские
  устройства обычно имеют USB-разъём, потому что USB повсеместен в ПК и
  смартфонах. А внутри автомобилей полно шин CAN. Некоторые цифровые
  датчики используют SPI, I2C или SMBUS.
])

#let url_matrix = "https://matrix.to/#/#rust-embedded:matrix.org"
#tr(
en: [
  If you happen to be interested in developing abstractions in the
  `embedded-hal` or implementations of peripherals in general, don't be
  shy to open an issue in the HAL repositories. Alternatively you could
  also join the #link(url_matrix)[Rust Embedded matrix channel]
  and get into contact with most of the people who built the stuff from
  above.
],
ru: [
  Если вам интересно разрабатывать абстракции в `embedded-hal` или
  реализации периферии вообще, не стесняйтесь открывать issue в
  репозиториях HAL. Кроме того, можно присоединиться к
  #link(url_matrix)[чату Rust Embedded в Matrix]
  и связаться с большинством людей, которые создали всё перечисленное
  выше.
])

= #tr(
  en: [General Embedded-Relevant Topics],
  ru: [Общие темы, важные для встраиваемых систем],
)

#tr(
en: [
  These topics cover items that are not specific to our device, or the
  hardware on it. Instead, they discuss useful techniques that could be
  used on embedded systems.
],
ru: [
  Эти темы касаются не конкретно нашего устройства и не его аппаратуры, а
  полезных приёмов, которые можно применять во встраиваемых системах.
])

#tr(
en: [
  Most of the hardware we will discuss here is not available on the MB2
  --- but much of it could easily be added by connecting a cheap piece of
  hardware to the MB2 edge-card connector, either driving it directly or
  using something like SPI or I2C to control it.
],
ru: [
  Большая часть оборудования, которое мы здесь обсудим, недоступна на MB2,
  но многое можно легко добавить, подключив недорогое устройство к
  краевому разъёму MB2 --- либо управляя им напрямую, либо используя SPI
  или I2C.
])

== #tr(
  en: [Multitasking],
  ru: [Многозадачность],
)

#tr(
en: [
  Most of our programs executed a single task. How could we achieve
  multitasking in a system with no OS, and thus no threads? There are two
  main approaches to multitasking: preemptive multitasking and cooperative
  multitasking.
],
ru: [
  Большинство наших программ выполняли одну задачу. Как добиться
  многозадачности в системе без ОС, а значит, без потоков? Существует два
  основных подхода к многозадачности: вытесняющая многозадачность
  (preemptive) и кооперативная (cooperative).
])

#tr(
en: [
  In preemptive multitasking a task that's currently being executed can,
  at any point in time, be _preempted_ (interrupted) by another task.
  On preemption, the first task will be suspended and the processor will
  instead execute the second task. At some point the first task will be
  resumed. Microcontrollers provide hardware support for preemption in the
  form of _interrupts_. We were introduced to interrupts when we
  built our snake game in #link(<snake-game>)[chapter 16].
],
ru: [
  При вытесняющей многозадачности выполняемая задача может в любой момент
  быть _вытеснена_ (прервана) другой задачей. При вытеснении первая
  задача приостанавливается, а процессор выполняет вторую. Через некоторое
  время первая задача возобновляется. Микроконтроллеры поддерживают
  вытеснение на уровне железа в виде _прерываний_. С прерываниями мы
  познакомились, когда создавали игру «Змейка» в
  #link(<snake-game>)[главе 16].
])

#tr(
en: [
  In cooperative multitasking a task that's being executed will run until
  it reaches a _suspension point_. When the processor reaches that
  suspension point it will stop executing the current task and instead go
  and execute a different task. At some point the first task will be
  resumed. The main difference between these two approaches to
  multitasking is that in cooperative multitasking _yields_ execution
  control at _known_ suspension points instead of being forcefully
  preempted at any point of its execution.
],
ru: [
  При кооперативной многозадачности выполняемая задача работает до тех
  пор, пока не дойдёт до _точки приостановки_. Достигнув такой точки,
  процессор прекращает текущую задачу и выполняет другую. Через некоторое
  время первая задача возобновляется. Главное отличие этих подходов в том,
  что при кооперативной многозадачности задача _отдаёт_ управление в
  _известных_ точках приостановки, а не принудительно вытесняется в
  произвольный момент своего выполнения.
])

== #tr(
  en: [Gyroscopes],
  ru: [Гироскопы],
)

#tr(
en: [
  As part of our Punch-o-meter exercise, we used the Accelerometer to
  measure changes in acceleration in three dimensions. But there are other
  motion sensors such as gyroscopes, which allows us to measure changes in
  "spin" in three dimensions.
],
ru: [
  В задаче «Измеритель удара» мы использовали акселерометр, чтобы измерять
  изменения ускорения в трёх измерениях. Но есть и другие датчики
  движения, например гироскопы, которые позволяют измерять изменения
  «вращения» в трёх измерениях.
])

#tr(
en: [
  This can be very useful when trying to build certain systems, such as a
  robot that wants to avoid tipping over. Additionally, the data from a
  sensor like a gyroscope can also be combined with data from
  accelerometer using a technique called Sensor Fusion (see below for more
  information).
],
ru: [
  Это очень полезно при создании некоторых систем, например робота,
  который не должен опрокидываться. Кроме того, данные такого датчика, как
  гироскоп, можно объединять с данными акселерометра с помощью метода,
  который называется сенсорным слиянием (sensor fusion; подробнее см.
  ниже).
])

== #tr(
  en: [Servo and Stepper Motors],
  ru: [Сервоприводы и шаговые двигатели],
)

#tr(
en: [
  While some motors are used primarily just to spin in one direction or
  the other, for example driving a remote control car forwards or
  backwards, it is sometimes useful to measure more precisely how a motor
  rotates.
],
ru: [
  Некоторые моторы используются в основном просто для вращения в ту или
  иную сторону, например чтобы ехать на радиоуправляемой машинке вперёд
  или назад. Но иногда полезно точнее измерять, как вращается мотор.
])

#tr(
en: [
  A microcontroller can be used to drive Servo or Stepper motors, which
  allow for more precise control of how many turns are being made by the
  motor, or can even position the motor in one specific place, for example
  if we wanted to move the arms of a clock to a particular direction.
],
ru: [
  Микроконтроллер может управлять сервоприводами или шаговыми двигателями,
  которые позволяют точнее контролировать количество оборотов мотора или
  даже установить его в определённое положение --- например, если нужно
  повернуть стрелки часов в нужное направление.
])

== #tr(
  en: [Sensor fusion],
  ru: [Сенсорное слияние (sensor fusion)],
)

#tr(
en: [
  The micro:bit contains two motion sensors: an accelerometer and a
  magnetometer. On their own these measure (proper) acceleration and (the
  Earth's) magnetic field. But these magnitudes can be "fused" into
  something more useful: a "robust" measurement of the orientation of the
  board, with less measurement error than that of any single sensor.
],
ru: [
  В micro:bit есть два датчика движения: акселерометр и магнитометр. По
  отдельности они измеряют (собственное) ускорение и (земное) магнитное
  поле. Но эти величины можно «слить» в нечто более полезное: «устойчивое»
  измерение ориентации платы с меньшей погрешностью, чем у любого
  отдельного датчика.
])

#tr(
en: [
  This idea of deriving more reliable data from different sources is known
  as sensor fusion.
],
ru: [
  Идея получения более надёжных данных из разных источников известна как
  сенсорное слияние (sensor fusion).
])

#divider()

#tr(
en: [
  So where to next?
],
ru: [
  Куда дальше?
])

#tr(
en: [
  First and foremost, join us on the
  #link(url_matrix)[Rust Embedded matrix channel].
  Lots of people who contribute or work on embedded software hang out
  there, including, for example, the people who wrote the `microbit` BSP,
  the `nrf52-hal` crate, the `embedded-hal` crates, etc. We are happy to
  help you get started or move on with embedded programming in Rust!
],
ru: [
  Прежде всего присоединяйтесь к
  #link(url_matrix)[чату Rust Embedded в Matrix].
  Там собирается много людей, которые участвуют в разработке встраиваемого
  ПО, в том числе те, кто написал BSP `microbit`, крейт `nrf52-hal`,
  крейты `embedded-hal` и т. д. Мы будем рады помочь вам начать или
  продолжить программировать встраиваемые системы на Rust!
])

#let ln_microbit = link("https://github.com/nrf-rs/microbit/")[`microbit-v2`]
#let url_awesome = "https://github.com/rust-embedded/awesome-embedded-rust/"
#let ln_rtic = link("https://rtic.rs")[RTIC]
#let ln_hal = link("https://github.com/rust-embedded/embedded-hal")[`embedded-hal`]
#tr(
en: [
  There are many other options:
  - You could check out the examples in the #ln_microbit board support crate.
    All those examples work for the micro:bit board you have.
  - If you are looking for a general overview of what is available in Rust
    Embedded right now check out the
    #link(url_awesome)[Awesome Rust Embedded] list.
  - You could check out #ln_embassy. This is a
    modern efficient cooperative multitasking framework that supports
    concurrent execution using Rust `async/await`.
  - You could check out Real-Time Interrupt-driven Concurrency #ln_rtic.
    RTIC is a very efficient preemptive multitasking framework that
    supports task prioritization and deadlock-free execution.
  - You could check out more abstractions of the #ln_hal project and
    maybe even try and write your own platform agnostic driver based on it.
  - You could try running Rust on a different development board. Popular
    boards such as the ESP-32, Raspberry Pi, or Arduino have their own
    active Rust developer communities.
],
ru: [
  Есть и много других вариантов:
  - Можно посмотреть примеры в крейте поддержки платы #ln_microbit.
    Все эти примеры работают на вашей плате micro:bit.
  - Если хотите общий обзор того, что сейчас есть в Rust Embedded,
    посмотрите список #link(url_awesome)[Awesome Rust Embedded].
  - Можно познакомиться с #ln_embassy.
    Это современный эффективный фреймворк кооперативной многозадачности,
    который поддерживает конкурентное выполнение с помощью `async/await` в Rust.
  - Можно познакомиться с Real-Time Interrupt-driven Concurrency
    #ln_rtic. RTIC --- очень эффективный фреймворк
    вытесняющей многозадачности, который поддерживает приоритизацию задач
    и выполнение без взаимных блокировок (deadlock-free).
  - Можно изучить другие абстракции проекта #ln_hal
    и даже попробовать написать на его основе собственный драйвер, не
    зависящий от платформы.
  - Можно попробовать запустить Rust на другой отладочной плате. У
    популярных плат, таких как ESP-32, Raspberry Pi или Arduino, есть свои
    активные сообщества Rust-разработчиков.
])
