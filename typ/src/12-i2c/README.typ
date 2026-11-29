#import "../../config.typ": *

#h1([I2C])
<i2c>

#tr(
en: [
  We just saw the UART serial communication format. UART serial is widely
  used because it is simple and has been around almost forever. (Remember
  how the host device is called a "tty" for "TeleTYpe"? Yeah, that.) This
  ubiquity and simplicity makes it a popular choice for simple
  communications.
],
ru: [
  Мы только что разобрали формат последовательной связи UART. UART широко
  используется, потому что он прост и существует почти вечно. (Помните,
  почему устройство в системе называется «tty» --- от «TeleTYpe»? Ну вот.)
  Эта распространённость и простота делают его популярным выбором для
  простой связи.
])

#tr(
en: [
  Because of hardware limitations on line length _vs_ signal quality
  and because of difficulty of accurate decoding, UART serial typically
  caps out at about 115200 baud under ideal conditions. A UART serial port
  has both low bandwidth (11.5KB/s) and high latency (87µs/byte).
],
ru: [
  Из-за аппаратных ограничений, связанных с соотношением длины линии и
  качества сигнала, а также из-за сложности точного декодирования, UART
  обычно ограничен примерно 115 200 бодами в идеальных условиях.
  Последовательный порт UART обладает и низкой пропускной способностью
  (11,5 КБ/с), и высокой задержкой (87 мкс на байт).
])

#tr(
en: [
  UART serial is point-to-point: there is no way to connect three or more
  devices to the same wire, and each wire requires a dedicated hardware
  device on each end.
],
ru: [
  UART --- это соединение «точка-точка»: к одному проводу нельзя
  подключить три и более устройств, а каждый провод требует выделенного
  аппаратного блока на каждом конце.
])

#tr(
en: [
  The good news (and the bad news) is that there are _plenty_ of
  other hardware-assisted serial communication protocols in the embedded
  space that overcome these limitations. Some of them are widely used in
  digital sensors.
],
ru: [
  Хорошая новость (и одновременно плохая) в том, что во встраиваемых
  системах есть _множество_ других аппаратно поддерживаемых
  протоколов последовательной связи, которые преодолевают эти ограничения.
  Некоторые из них широко используются в цифровых датчиках.
])

#tr(
en: [
  The micro:bit board we are using has two motion sensors in it: an
  accelerometer and a magnetometer. Both of these sensors are packaged
  into a single component and can be accessed via an I2C bus.
],
ru: [
  В плате micro:bit, которую мы используем, есть два датчика движения:
  акселерометр и магнитометр. Оба датчика упакованы в один компонент и
  доступны по шине I2C.
])

#tr(
en: [
  I2C is pronounced "EYE-SQUARED-CEE" and stands for Inter-Integrated
  Circuit. I2C is a _synchronous_ serial _bus_ communication
  protocol: it uses two lines to exchange data: a data line (SDA) and a
  clock line (SCL). The clock line is used to synchronize the
  communication. Synchronous serial can run faster and more reliably than
  async serial. I2C devices have _bus addresses_: the hardware
  implementation allows sending bytes to a particular device, with other
  devices connected to the same wires ignoring this communication.
],
ru: [
  I2C произносится «ай-квадрат-си» и расшифровывается как Inter-Integrated
  Circuit («межмикросхемная связь»). I2C --- это _синхронный_
  последовательный протокол для _шины_: он использует две линии для
  обмена данными, линию данных (SDA) и линию тактирования (SCL). Линия
  тактирования синхронизирует обмен. Синхронная последовательная связь
  может работать быстрее и надёжнее асинхронной. У устройств I2C есть
  _адреса на шине_: аппаратная реализация позволяет отправлять байты
  конкретному устройству, а остальные устройства на тех же проводах
  игнорируют такой обмен.
])

#let (src, alt) = (
  "../assets/I2C_controller-target.svg",
  ts(
    en: "I2C Controller and Targets",
    ru: "Контроллер и target-устройства I2C",
  )
)
#link("https://commons.wikimedia.org/wiki/File:I2C_controller-target.svg", if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
    height: 360,
  )
} else {
  figure(
    image(
      src,
      height: 20.4em,
    ),
    caption: alt,
  )
})

#tr(
en: [
  I2C uses a _controller_/_target_ model: the controller is the
  device that _starts_ and drives the communication with a target
  device. Several devices can be connected to the same bus at the same
  time, and can choose to act either as a controller or as a target. A
  controller device can communicate with a specific target device by first
  broadcasting the target address to the bus. This address can be 7 bits
  or 10 bits long. Once a controller has started a communication with a
  target, no device is other than the controller and target is allowed to
  transmit on the bus until the controller ends the communication.
],
ru: [
  I2C использует модель _контроллер_/_target_: контроллер ---
  это устройство, которое _начинает_ обмен с target-устройством и
  управляет им. К одной шине одновременно может быть подключено несколько
  устройств, и каждое может работать либо как контроллер, либо как target.
  Контроллер обращается к конкретному target-устройству, сначала передавая
  на шину его адрес. Этот адрес может быть 7- или 10-битным. Как только
  контроллер начал обмен с target-устройством, никакое другое устройство,
  кроме контроллера и этого target, не может передавать данные по шине,
  пока контроллер не завершит обмен.
])

#quote(block: true)[
#tr(
en: [
  *NOTE* "Controller/target" was formerly referred to as
  "master/slave". You may still see that in literature or as labeling on
  boards. This terminology is now deprecated both in official standards
  and newer documents, but is used in the Nordic manual for our nRF52833
  part and in some embedded Rust documentation.
],
ru: [
  *ПРИМЕЧАНИЕ* Пару «controller/target» раньше называли
  «master/slave» (ведущий/ведомый). Такое название вы ещё можете встретить
  в литературе или на надписях на платах. Официальные стандарты и новые
  документы теперь считают эту терминологию устаревшей, но её всё ещё
  использует руководство Nordic по нашему чипу nRF52833 и некоторые
  документы по встраиваемому Rust.
])
]

#tr(
en: [
  The clock line determines how fast data can be exchanged. The MB2 I2C
  interface can operate at speeds of 100, 250 or 400 Kbps. With other
  devices even faster modes are possible.
],
ru: [
  Линия тактирования определяет, как быстро можно обмениваться данными.
  Интерфейс I2C на MB2 может работать на скоростях 100, 250 или 400
  Кбит/с. Другие устройства поддерживают и более высокие режимы.
])
