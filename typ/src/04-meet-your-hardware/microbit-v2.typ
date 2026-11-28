#import "../../config.typ": *

#h1((
  en: [Nordic nRF52833 (the "nRF52", micro:bit v2)],
  ru: [Nordic nRF52833 («nRF52», micro:bit v2)],
), offset: whole)

#let wiki_qfn = "https://en.wikipedia.org/wiki/Flat_no-leads_package"
#tr(
en: [
  Our MCU has 73 tiny metal *pins* sitting right underneath it
  (it's a so called #link(wiki_qfn)[aQFN73]
  chip). These pins are connected to *traces*, the little "roads"
  that act as the wires connecting components together on the board. The
  MCU can dynamically alter the electrical properties of the pins. This
  works similarly to a light switch, altering how electrical current flows
  through a circuit. By enabling or disabling electrical current to flow
  through a specific pin, an LED attached to that pin (via the traces) can
  be turned on and off.
],
ru: [
  Под нашим MCU находятся 73 крошечных металлических *вывода* (это
  так называемый чип #link(wiki_qfn)[aQFN73]).
  Эти выводы соединены с *дорожками* --- маленькими «дорогами»,
  которые служат проводами, соединяющими компоненты на плате. MCU может
  динамически менять электрические свойства выводов. Это работает примерно
  как выключатель света: меняется то, как электрический ток проходит по
  цепи. Включая или выключая ток через конкретный вывод, можно зажигать и
  гасить светодиод, подключённый к этому выводу (через дорожки).
])

#let ln_nordic = link("https://www.nordicsemi.com/")[Nordic Semiconductor]
#let url_nrf52 = "https://www.nordicsemi.com/products/nrf52833"
#let url_nrf52_ps = "https://docs-be.nordicsemi.com/bundle/ps_nrf52833/attach/nRF52833_PS_v1.7.pdf"
#tr(
en: [
  Each manufacturer uses a different part numbering scheme, but many will
  allow you to determine information about a component simply by looking
  at the part number. Looking at our MCU's part number we find
  `N52833 QIAAA0 2024AL`: you probably cannot see it with your bare eye,
  but it is on the chip. (If you have a later revision of MB2, your number
  may vary somewhat. This not an issue. The `N52833` part should be there,
  though.) The `N` at the front hints to us that this is a part
  manufactured by #ln_nordic.
  Looking up the part number on their website we quickly find the
  #link(url_nrf52)[product page].
  There we learn that our chip's main marketing point is that it is a
  "Bluetooth Low Energy and 2.4 GHz SoC" (SoC being short for "System on a
  Chip"), which explains the RF in the product name since RF is short for
  radio frequency. If we search through the documentation of the chip
  linked on the
  #link(url_nrf52)[product page] for
  a bit we find the
  #link(url_nrf52_ps)[product specification]
  which contains chapter 10 "Ordering Information" dedicated to explaining
  the weird chip naming. Here we learn that:
  - The `N52` is the MCU's series, indicating that there are other `nRF52`
    MCUs
  - The `833` is the part code
  - The `QI` is the package code, short for `aQFN73`
  - The `AA` is the variant code, indicating how much RAM and flash memory
    the MCU has, in our case 512 kilobyte flash and 128 kilobyte RAM
  - The `A0` is the build code, indicating the hardware version (`A`) as
    well as the product configuration (`0`)
  - The `2024AL` is a tracking code, hence it might differ on your chip
],
ru: [
  Каждый производитель использует собственную схему обозначений, но по
  номеру детали часто можно узнать о компоненте многое. Номер детали
  нашего MCU --- `N52833 QIAAA0 2024AL`. Невооружённым глазом его, скорее
  всего, не разглядеть, но он нанесён на чип.
  (Если у вас более поздняя ревизия MB2, номер может немного отличаться.
  Это не проблема, но часть `N52833` должна присутствовать.)
  Буква `N` в начале подсказывает, что деталь выпущена компанией #ln_nordic.
  Найдя номер детали на их сайте, мы быстро попадаем на
  #link(url_nrf52)[страницу продукта].
  Там мы узнаём, что главная особенность чипа --- это «Bluetooth Low
  Energy и 2.4 GHz SoC» (SoC --- «system on a chip», «система на
  кристалле»), что объясняет и RF в названии: RF --- это радиочастота
  (radio frequency).
  Если немного поискать, на #link(url_nrf52)[странице продукта]
  обнаружится ссылка на #link(url_nrf52_ps)[спецификацию продукта].
  В ней глава 10, «Ordering Information», посвящена расшифровке странного
  обозначения чипа. Там мы узнаём следующее:
  - `N52` --- серия MCU, указывающая на то, что существуют и другие MCU
    `nRF52`
  - `833` --- код модели
  - `QI` --- код корпуса, сокращение от `aQFN73`
  - `AA` --- код варианта, показывающий, сколько в MCU оперативной и
    флеш-памяти: в нашем случае 512 КБ флеш-памяти и 128 КБ оперативной
    памяти
  - `A0` --- код сборки: версия аппаратного обеспечения (`A`) и
    конфигурация продукта (`0`)
  - `2024AL` --- служебный код, поэтому на вашем чипе он может отличаться
])

#tr(
en: [
  The #link(url_nrf52_ps)[product specification]
  does of course contain a lot more useful information about the chip: for
  example, that the chip is an Arm® Cortex™-M4 32-bit processor.
],
ru: [
  Конечно, #link(url_nrf52_ps)[спецификация продукта] содержит гораздо больше полезной
  информации о чипе, например то, что это 32-битный процессор Arm®
  Cortex™-M4.
])

= #tr(
  en: [Arm? Cortex-M4?],
  ru: [Что за Arm и Cortex-M4?],
)

#tr(
en: [
  If our chip is manufactured by Nordic, then who is Arm? And if our chip
  is the nRF52833, what is the Cortex-M4?
],
ru: [
  Если наш чип выпускает Nordic, то кто такой Arm? А если наш чип ---
  nRF52833, то что такое Cortex-M4?
])

#let url_arm = "https://www.arm.com/"

#tr(
en: [
  You might be surprised to hear that while "Arm-based" chips are quite
  popular, the company behind the "Arm" trademark
  (#link(url_arm)[Arm Holdings]) doesn't actually
  manufacture chips for purchase. Instead, their primary business model is
  to just _design_ parts of chips. They will then license those
  designs to manufacturers, who will in turn implement the designs
  (perhaps with some of their own tweaks) in the form of physical hardware
  that can then be sold. Arm's strategy here is different from companies
  like Intel, which both designs _and_ manufactures their chips.
],
ru: [
  Может быть, вас удивит, что, хотя чипы на основе «Arm» очень популярны,
  компания, владеющая торговой маркой «Arm»
  (#link(url_arm)[Arm Holdings]), на самом деле не
  выпускает чипы для продажи. Её основная бизнес-модель ---
  _проектировать_ отдельные части чипов. Затем она лицензирует эти
  разработки производителям, которые, в свою очередь, реализуют их (иногда
  с собственными доработками) в виде физического оборудования, которое
  затем продаётся. Стратегия Arm отличается от стратегии таких компаний,
  как Intel, которая и _проектирует_, и _производит_ свои чипы.
])

#tr(
en: [
  Arm licenses a bunch of different designs. Their "Cortex-M" family of
  designs are mainly used as the core in microcontrollers. For example,
  the Cortex-M4 (the core our chip is based on) is designed for low cost
  and low power usage. The Cortex-M7 is higher cost, but with more
  features and performance.
],
ru: [
  Arm лицензирует множество разных разработок. Семейство «Cortex-M» в
  основном используется как ядро микроконтроллеров. Например, Cortex-M4
  (ядро, на котором основан наш чип) рассчитано на низкую стоимость и
  малое энергопотребление. Cortex-M7 дороже, но обладает большими
  возможностями и производительностью.
])

#tr(
en: [
  Luckily, you don't need to know too much about different types of
  processors or Cortex designs for the sake of this book. However, you are
  hopefully now a bit more knowledgeable about the terminology of your
  device. While you are working specifically with an nRF52833, you might
  find yourself reading documentation and using tools for Cortex-M-based
  chips, as the nRF52833 is based on a Cortex-M design.
],
ru: [
  К счастью, для этой книги не нужно много знать о разных типах
  процессоров или проектах Cortex. Надеюсь, однако, что теперь вы немного
  лучше разбираетесь в терминологии своего устройства. Хотя вы работаете
  именно с nRF52833, вам может встретиться документация и инструменты для
  чипов на базе Cortex-M, ведь nRF52833 построен на разработке Cortex-M.
])
