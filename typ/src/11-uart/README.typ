#import "../../config.typ": *

#h1([UART])
<uart>

#tr(
en: [
  Our microcontroller (like most) has UART ("Universal Asynchronous
  Receiver/Transmitter) peripherals. There are two kinds of UART
  peripheral on the MB2: the older `UART` and the newer `UARTE` ("UART
  with Easy DMA”). We will use a `UARTE` peripheral to talk to our
  hardware serial port.
],
ru: [
  Наш микроконтроллер (как и большинство) содержит периферийные устройства
  UART («Universal Asynchronous Receiver/Transmitter», универсальный
  асинхронный приёмопередатчик). На MB2 есть два вида UART: старый `UART`
  и новый `UARTE` («UART with Easy DMA», UART с простым DMA). Для связи с
  аппаратным последовательным портом мы будем использовать периферию
  `UARTE`.
])

#tr(
en: [
  Throughout this chapter, we'll use serial communication to exchange
  information between the microcontroller and your computer.
],
ru: [
  На протяжении этой главы мы будем использовать последовательную связь,
  чтобы обмениваться информацией между микроконтроллером и вашим
  компьютером.
])
