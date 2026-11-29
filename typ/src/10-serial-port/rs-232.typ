#import "../../config.typ": *

= RS-232

#tr(
en: [
  This is for sure an optional section, but you might find it useful to
  know this stuff when talking with folks about serial in the future.
],
ru: [
  Это точно необязательный раздел, но знать эти вещи может быть полезно
  при разговорах о последовательных портах с коллегами.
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
],
ru: [
  Самые ранние стандартные последовательные порты, о которых мне известно,
  появились примерно в 1960 году, когда был принят стандарт
  #link(url_rs232)[RS-232] (Revised Standard
  232, «пересмотренный стандарт 232»; «непересмотренной» версии у этого
  стандарта, похоже, не было). Было бы интересно взглянуть на
  #link(url_rs232_spec)[стандарт RS-232]:
  если у вас завалялись 65 долларов США, которые вам не терпится отдать
  Ассоциации телекоммуникационной промышленности, --- пожалуйста.
  (Отраслевые ассоциации почему-то совершенно не знают понятия «стыд».
  Вздох.)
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
],
ru: [
  RS-232 был способом подключить оборудование передачи данных (DCE; модем)
  к оконечному оборудованию данных (DTE; терминалу), используя всего один
  провод для передачи в каждом направлении: протокол передачи данных
  описан в другом месте этой главы. Скорость передачи можно было
  настраивать: обычно использовали скорость модема, если он был подключён,
  поэтому «стандартные» скорости RS-232 обычно совпадали и со
  «стандартными» скоростями модемов --- 300, 600, 1200, 2400, 9600 bps и
  т. д.
])

#tr(
en: [
  RS-232 also supported some other wires to do hardware "handshaking"
  (each end could signal that it was not taking data right now because it
  was busy) and various phone functions ("Is the phone ringing?", "Take
  the phone off hook", etc). RS-232 used a 25-pin "D" connector;
  signalling voltages were -12V for high and +12V for low, an old phone
  company standard.
],
ru: [
  RS-232 также поддерживал дополнительные провода для аппаратного
  «рукопожатия» (handshaking): каждая сторона могла сообщить, что сейчас
  не принимает данные, потому что занята, а также различные телефонные
  функции («Звонит ли телефон?», «Снять трубку» и т. д.). RS-232
  использовал 25-контактный разъём типа «D»; уровни сигналов: -12 В для
  логической единицы и +12 В для логического нуля --- старый стандарт
  телефонных компаний.
])

#let (src, alt) = (
  "../assets/DB-25_male.jpg",
  ts(
    en: "Standard serial port connector DB-25",
    ru: "Стандартный разъём последовательного порта DB-25",
  )
)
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
],
ru: [
  Когда в дело вступили компьютеры, RS-232 стал неудобным. Большие
  компьютеры обычно подключали как DCE, чтобы общаться с терминалами, а
  микрокомпьютеры --- как DTE, чтобы общаться с модемами.
])

#tr(
en: [
  The IBM-PC AT popularized a smaller 9-pin connector (DE-9, often
  referred to as DB-9) version of the RS-232 port.
],
ru: [
  IBM-PC AT популяризировал более компактную версию порта RS-232 с
  9-контактным разъёмом (DE-9, часто называемым DB-9).
])

#let (src, alt) = (
  "../assets/Serial_port.jpg",
  ts(
    en: "Standard serial port connector DE-9",
    ru: "Стандартный разъём последовательного порта DE-9",
  )
)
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
],
ru: [
  В итоге стало обычным убирать большую часть или все служебные провода
  последовательных портов, сводя интерфейс к трём проводам (передача ---
  приём --- земля). Также стало обычным использовать уровни сигналов 0
  В/+5 В, а позже 0 В/+3,3 В, чтобы избежать «странных» напряжений и
  проблем с интерфейсом.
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
],
ru: [
  Microsoft намеренно разработала USB как стандарт на замену RS-232: с его
  громоздкой проводкой, разными разъёмами, напряжениями и скоростями
  передачи обычному пользователю было слишком сложно подключать устройства
  к ПК. Поскольку на момент появления USB большинство модемов ещё работали
  по RS-232, Microsoft разработала класс USB-устройств CDC-ACM специально
  для общения с адаптерами RS-232, которые использовались с этими
  модемами.
])
