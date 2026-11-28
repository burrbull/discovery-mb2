#import "../../config.typ": *

#h1((
  en: [Read a single register],
  ru: [Чтение одного регистра],
), offset: whole)
<i2c-read-a-single-register>

#tr(
en: [
  Let's put all that theory into practice!
],
ru: [
  Пора применить всю эту теорию на практике!
])

#tr(
en: [
  First things first we need to know the target addresses of both the
  accelerometer and the magnetometer inside the chip, these can be found
  in the LSM303AGR's datasheet on page 39 and are:
  - 0011001 for the accelerometer
  - 0011110 for the magnetometer
],
ru: [
  Прежде всего нужно узнать адреса target-устройств акселерометра и
  магнитометра внутри чипа. Их можно найти в даташите LSM303AGR на
  странице 39. Они такие:
  - 0011001 --- для акселерометра
  - 0011110 --- для магнитометра
])

#quote(block: true)[
#tr(
en: [
  *NOTE* Remember that these are only the 7 leading bits of the
  address, the 8th bit is going to be the bit that determines whether we
  are performing a read or write.
],
ru: [
  *ПРИМЕЧАНИЕ* Помните, что это только 7 старших битов адреса:
  восьмой бит определяет, выполняем мы чтение или запись.
])
]

#tr(
en: [
  Next up we'll need a register to read from. Lots of I2C chips out there
  will provide some sort of device identification register for their
  controllers to read. Considering the thousands (or even millions) of I2C
  chips out there it is highly likely that at some point two chips with
  the same address will end up being built (after all the address is
  "only" 7 bit wide). With this device ID register a driver can make sure
  that it is indeed talking to a LSM303AGR and not some other chip that
  just happens to have the same address. As you can read in the
  LSM303AGR's datasheet (specifically on page 46 and 61) this part does
  provide two registers --- `WHO_AM_I_A` at address `0x0f` and
  `WHO_AM_I_M` at address `0x4f` --- which contain some bit patterns that
  are unique to the device. (The "A" is for "Accelerometer" and the "M" is
  for "Magnetometer".)
],
ru: [
  Дальше нужен регистр, из которого будем читать. Многие I2C-чипы
  предоставляют регистр идентификации устройства, который контроллер может
  прочитать. Учитывая тысячи (а то и миллионы) I2C-чипов, весьма вероятно,
  что рано или поздно будут выпущены два чипа с одинаковым адресом (ведь
  адрес --- «всего лишь» 7 бит). С помощью регистра идентификации драйвер
  может убедиться, что он действительно общается с LSM303AGR, а не с
  каким-то другим чипом, который случайно имеет тот же адрес. Как сказано
  в даташите LSM303AGR (в частности, на страницах 46 и 61), у этого
  устройства есть два таких регистра: `WHO_AM_I_A` по адресу `0x0f` и
  `WHO_AM_I_M` по адресу `0x4f`. В них записаны битовые шаблоны,
  уникальные для этого устройства. («A» --- от «Accelerometer»,
  акселерометр, а «M» --- от «Magnetometer», магнитометр.)
])

#let url_nrf52_ps = "https://docs-be.nordicsemi.com/bundle/ps_nrf52833/attach/nRF52833_PS_v1.7.pdf"
#tr(
en: [
  The only thing missing now is the software part: we need to determine
  which API of the `microbit` or a HAL crate we should use for this. If
  you read through the
  #link(url_nrf52_ps)[nRF52833 Product Specification]
  you will soon find out that it doesn't actually have an I2C-specific
  peripheral. Instead, it has more general-purpose I2C-compatible
  peripherals called TWI ("Two-Wire Interface"), TWIM ("Two-Wire Interface
  Master") and TWIS ("Two-Wire Interface Slave"). We will normally be
  operating in controller mode and will use the newer TWIM, which supports
  "Easy DMA" --- the TWI is provided mostly for backward compatibility
  with older devices.
],
ru: [
  Осталась только программная часть: нужно понять, каким API `microbit`
  или HAL-крейта воспользоваться. Если прочитать
  #link(url_nrf52_ps)[спецификацию продукта nRF52833],
  вы скоро обнаружите, что отдельной периферии именно для I2C там нет.
  Вместо неё есть более универсальные периферийные блоки, совместимые с
  I2C, которые называются TWI («Two-Wire Interface», двухпроводный
  интерфейс), TWIM («Two-Wire Interface Master») и TWIS («Two-Wire
  Interface Slave»). Обычно мы будем работать в режиме контроллера и
  воспользуемся более новым TWIM, который поддерживает «Easy DMA»; TWI
  оставлен в основном для совместимости со старыми устройствами.
])

#let url_twim = "https://docs.rs/microbit-v2/0.11.0/microbit/hal/twim/index.html"
#tr(
en: [
  Now if we put the documentation of the #link(url_twim)[`twi(m)` module]
  from the `microbit` crate together with all the other information we
  have gathered so far we'll end up with this piece of code to read out
  and print the two device IDs (`examples/chip-id.rs`):
],
ru: [
  Теперь, если сопоставить документацию #link(url_twim)[модуля `twi(m)`]
  из крейта `microbit` со всей остальной собранной информацией, получится
  вот такой код, который читает и выводит оба идентификатора устройств
  (`examples/chip-id.rs`):
])

#insert-code(read("examples/chip-id.rs"))

#tr(
en: [
  Apart from the initialization, this piece of code should be straight
  forward if you understood the I2C protocol as described before. The
  initialization here works similarly to the one from the UART chapter. We
  pass the peripheral as well as the pins that are used to communicate
  with the chip to the constructor; and then the frequency we wish the bus
  to operate on, in this case 100 kHz (`K100`, since identifiers can't
  start with a digit).
],
ru: [
  Если не считать инициализации, этот код должен быть понятен, если вы
  разобрались в протоколе I2C, описанном выше. Инициализация работает так
  же, как в главе про UART. В конструктор мы передаём периферию, а также
  выводы, которые используются для связи с чипом, а затем частоту, на
  которой должна работать шина, --- в данном случае 100 кГц (`K100`,
  потому что идентификаторы в Rust не могут начинаться с цифры).
])

= #tr(
  en: [Testing it],
  ru: [Проверка],
)

#tr(
en: [
  As usual
],
ru: [
  Как обычно
])

```console
$ cargo embed --example chip-id
```

#tr(
en: [
  in order to test our little example program.
],
ru: [
  чтобы проверить нашу небольшую программу-пример.
])
