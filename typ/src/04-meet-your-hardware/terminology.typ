#import "../../config.typ": *

#h1((
  en: [Rust Embedded terminology],
  ru: [Терминология Rust Embedded],
), offset: whole)

#tr(
en: [
  Before we dive into programming the micro:bit let's have a quick look at
  the libraries and terminology that will be important for all the future
  chapters.
],
ru: [
  Прежде чем приступить к программированию micro:bit, быстро познакомимся
  с библиотеками и терминологией, которые будут важны во всех следующих
  главах.
])

= #tr(
  en: [Abstraction layers],
  ru: [Уровни абстракции],
)

#tr(
en: [
  For any fully supported microcontroller/board with a microcontroller,
  you will usually hear the following terms being used for their levels of
  abstraction:
],
ru: [
  Для любого полностью поддерживаемого микроконтроллера или платы с
  микроконтроллером вы обычно услышите такие термины для обозначения
  уровней абстракции:  
])

== #tr(
  en: [Peripheral Access Crate (PAC)],
  ru: [Peripheral Access Crate (PAC)],
)

#let ln_nrf52_pac = link("https://crates.io/crates/nrf52833-pac")[nRF52]
#tr(
en: [
  The job of the PAC is to provide a safe (ish) direct interface to the
  peripherals of the chip, allowing you to configure every last bit
  however you want (of course also in wrong ways). Usually you only ever
  have to deal with the PAC if either the layers that are higher up don't
  fulfill your needs or when you are developing higher-level code for
  them. Unsurprisingly, the PAC we are (mostly implicitly) going to use is
  for the #ln_nrf52_pac.
],
ru: [
  Задача PAC --- предоставить относительно безопасный прямой интерфейс к
  периферии чипа, позволяя настроить каждый бит так, как вам нужно
  (разумеется, в том числе и неправильно). Обычно с PAC приходится
  работать, только если верхние уровни не удовлетворяют вашим потребностям
  или если вы разрабатываете для них код более высокого уровня.
  Неудивительно, что PAC, который мы (по большей части неявно) будем
  использовать, --- это PAC для #ln_nrf52_pac.  
])

== #tr(
  en: [Hardware Abstraction Layer (HAL)],
  ru: [Hardware Abstraction Layer (HAL)],
)

#let ln_nrf52_hal = link("https://crates.io/crates/nrf52833-hal")[nRF52-hal]
#tr(
en: [
  The job of the HAL is to build up on top of the chip's PAC and provide
  an abstraction that is actually usable for someone who does not know
  about all the special behaviour of this chip. Usually a HAL abstracts
  whole peripherals away into single structs that can, for example, be
  used to send data around via the peripheral. We are going to use the
  #ln_nrf52_hal.
],
ru: [
  Задача HAL --- надстроиться над PAC чипа и предоставить абстракцию,
  которой действительно удобно пользоваться тому, кто не знает всех
  особенностей этого чипа. Обычно HAL скрывает целую периферию за
  отдельными структурами, с помощью которых, например, можно передавать
  данные через периферийное устройство. Мы будем использовать
  #ln_nrf52_hal.
])

== #tr(
  en: [Board Support Crate (BSP)],
  ru: [Board Support Crate (BSP)],
)

#tr(
en: [
  (In non-Rust situations this is usually called the Board Support
  Package, hence the acronym.)
],
ru: [
  (В не-Rust окружении это обычно называют Board Support Package ---
  отсюда и аббревиатура.)
])

#let url_bsp = "https://crates.io/crates/microbit-v2"
#tr(
en: [
  The job of the BSP is to abstract a whole board (such as the micro:bit)
  away at once. That means it has to provide abstractions to use both the
  microcontroller as well as the sensors, LEDs etc. that might be present
  on the board. Quite often (especially with custom-made boards) no
  pre-built BSP will be available. Instead you will be working with a HAL
  for the chip and build the drivers for the sensors either yourself or
  search for them on `crates.io`. Luckily for us though, the micro:bit
  does have a #link(url_bsp)[BSP], so we
  are going to use that on top of our HAL as well.
],
ru: [
  Задача BSP --- абстрагировать сразу всю плату (например, micro:bit). Это
  значит, что он должен предоставлять абстракции и для работы с
  микроконтроллером, и для датчиков, светодиодов и прочих компонентов,
  которые могут быть на плате. Довольно часто (особенно для самодельных
  плат) готового BSP не существует. Вместо этого вы будете работать с HAL
  для чипа и либо сами писать драйверы для датчиков, либо искать их на
  `crates.io`. К счастью, для micro:bit есть
  #link(url_bsp)[BSP], поэтому мы будем
  использовать его поверх нашего HAL.
])

= #tr(
  en: [Unifying the layers],
  ru: [Объединение уровней],
)

#let ln_hal = link("https://crates.io/crates/embedded-hal")[`embedded-hal`]
#tr(
en: [
  Next we are going to have a look at a very central piece of software in
  the Rust Embedded world: #ln_hal.
  As its name suggests it relates to the 2nd level of abstraction we
  got to know: the HALs. The idea behind #ln_hal is to
  provide a set of traits that describe behaviour which is usually shared
  across all implementations of a specific peripheral in all the HALs. For
  example one would always expect to have functions that are capable of
  turning the power on a pin either on or off: to switch an LED on and off
  on the board or whatever.
],
ru: [
  Далее рассмотрим очень важную часть программного обеспечения в
  экосистеме Rust Embedded: #ln_hal.
  Как следует из названия, она относится ко второму уровню абстракции, с
  которым мы уже познакомились: к HAL.
  Идея #ln_hal --- предоставить набор трейтов, описывающих поведение,
  которое обычно общее для всех реализаций конкретной периферии во всех HAL.
  Например, почти всегда нужны функции, которые включают и выключают вывод
  (скажем, чтобы зажечь и погасить светодиод на плате).
])

#tr(
en: [
  `embedded-hal` allows us to write a driver for some piece of hardware,
  for example a temperature sensor, that can be used on any chip for which
  an implementation of the #ln_hal traits exists.
  This is accomplished by writing the driver in such a way that it
  only relies on the #ln_hal traits.
  Drivers that are written in such a way are called
  _platform-agnostic_. Luckily for us, the drivers we will be getting
  from `crates.io` are almost all platform agnostic.
],
ru: [
  `embedded-hal` позволяет написать драйвер для какого-либо устройства,
  например датчика температуры, который можно использовать на любом чипе,
  для которого существует реализация трейтов #ln_hal. Этого добиваются,
  написав драйвер так, чтобы он опирался только на трейты #ln_hal.
  Такие драйверы называют _не зависящими от платформы_ (platform-agnostic).
  К счастью для нас, драйверы, которые мы будем брать с `crates.io`, почти
  все не зависят от платформы.
])

= #tr(
  en: [Further reading],
  ru: [Дополнительные материалы],
)

#let ln_thezoq2 = link("https://github.com/TheZoq2/")[TheZoq2]
#let yt_oxidize = "https://www.youtube.com/watch?v=vLYit_HHPaY"
#tr(
en: [
  If you want to learn more about these levels of abstraction, Franz
  Skarman (a.k.a. #ln_thezoq2) held a
  talk about this topic during Oxidize 2020:
  #link(yt_oxidize)[An Overview of the Embedded Rust Ecosystem].
],
ru: [
  Если хотите узнать больше об этих уровнях абстракции, Франц Скарман (он
  же #ln_thezoq2) выступил с докладом на эту тему на конференции Oxidize 2020:
  #link(yt_oxidize)[An Overview of the Embedded Rust Ecosystem].
])
