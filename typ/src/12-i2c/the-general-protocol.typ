#import "../../config.typ": *

#h1((
  en: [General protocol],
  ru: [Общий протокол],
), offset: whole)

#tr(
en: [
  The I2C protocol is more elaborate than the serial communication
  protocol because it supports structured communication between several
  devices. Let's see how it works:
],
ru: [
  Протокол I2C сложнее протокола последовательной связи, потому что
  поддерживает структурированный обмен между несколькими устройствами.
  Посмотрим, как он работает:
])

= #tr(
  en: [Controller → Target],
  ru: [Контроллер → Target],
)

#tr(
en: [
  If the Controller wants to send data to the Target:
  + Controller: Broadcast START
  + C: Broadcast target address (7 bits) + the R/W (8th) bit set to WRITE
  + Target: Responds ACK (ACKnowledgement)
  + C: Send one byte
  + T: Responds ACK
  + Repeat steps 4 and 5 zero or more times
  + C: Broadcast STOP, or begin a new read transaction
],
ru: [
  Если контроллер хочет отправить данные target-устройству:
  + Контроллер: передаёт START
  + К: передаёт адрес target (7 бит) и восьмой бит R/W, установленный в
    WRITE (запись)
  + Target: отвечает ACK (подтверждение)
  + К: отправляет один байт
  + T: отвечает ACK
  + Повторить шаги 4 и 5 ноль или более раз
  + К: передаёт STOP или начинает новую транзакцию чтения
])

#quote(block: true)[
#tr(
en: [
  *NOTE* The target address could have been 10 bits instead of 7
  bits long. Nothing else would have changed.
],
ru: [
  *ПРИМЕЧАНИЕ* Адрес target мог бы быть 10-битным, а не 7-битным.
  Ничего другого при этом не изменилось бы.
])
]

= #tr(
  en: [Controller ← Target],
  ru: [Контроллер ← Target],
)

#tr(
en: [
  If the controller wants to read data from the target:
  + C: Broadcast START
  + C: Broadcast target address (7 bits) + the R/W (8th) bit set to READ
  + T: Responds with ACK
  + T: Send byte
  + C: Responds with ACK
  + Repeat steps 4 and 5 zero or more times
  + C: Broadcast STOP, or begin a new write transaction
],
ru: [
  Если контроллер хочет прочитать данные из target-устройства:
  + К: передаёт START
  + К: передаёт адрес target (7 бит) и восьмой бит R/W, установленный в
    READ (чтение)
  + T: отвечает ACK
  + T: отправляет байт
  + К: отвечает ACK
  + Повторить шаги 4 и 5 ноль или более раз
  + К: передаёт STOP или начинает новую транзакцию записи
])

#quote(block: true)[
#tr(
en: [
  *NOTE* The target address could have been 10 bits instead of 7
  bits long. Nothing else would have changed.
],
ru: [
  *ПРИМЕЧАНИЕ* Адрес target мог бы быть 10-битным, а не 7-битным.
  Ничего другого при этом не изменилось бы.
])
]

= #tr(
  en: ["Device Registers"],
  ru: [«Регистры устройства»],
)

#tr(
en: [
  Many I2C targets are organized internally as having "device registers",
  each with an 8-bit address and 8-bit contents. Typically, device
  registers are written with a two-byte write: the first byte is the
  register address and the second the new register value.
],
ru: [
  Многие target-устройства I2C внутри организованы как набор «регистров
  устройства», у каждого из которых есть 8-битный адрес и 8-битное
  содержимое. Обычно регистры записываются двухбайтовой записью: первый
  байт --- адрес регистра, второй --- новое значение регистра.
])

#tr(
en: [
  A so-called "combined" or "split" transaction might consist of a write
  to the target followed by an immediate read back from the target, as
  shown in the diagram above. Typically, device registers are read in this
  way: the device register address is written and then the current device
  register value is immediately read back.
],
ru: [
  Так называемая «комбинированная» или «разделённая» транзакция может
  состоять из записи в target, после которой сразу же читается ответ от
  target, как показано на схеме выше. Обычно регистры устройства читаются
  именно так: сначала записывается адрес регистра, а затем сразу читается
  его текущее значение.
])

#tr(
en: [
  Some I2C targets can read and write multiple device registers with
  adjacent addresses through some form of "address auto-increment", which
  permits sending just the first device register address and then relying
  on the device to increment the address for subsequent reads or writes.
],
ru: [
  Некоторые target-устройства I2C могут читать и записывать несколько
  регистров с соседними адресами благодаря некой форме «автоинкремента
  адреса»: достаточно передать адрес первого регистра, а дальше устройство
  само увеличивает адрес для последующих чтений или записей.
])

#tr(
en: [
  I2C is a complex protocol, and there are many variations and special
  features out there. Read the manual for your target carefully to see
  what needs to be done to talk to it.
],
ru: [
  I2C --- сложный протокол, и существует много его вариаций и
  особенностей. Внимательно читайте руководство к вашему
  target-устройству, чтобы понять, что нужно сделать для связи с ним.
])
