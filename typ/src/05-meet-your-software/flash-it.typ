#import "../../config.typ": *

#h1((
  en: [Flash it],
  ru: [Прошивка],
), offset: whole)
<meet-software-flash>

#tr(
en: [
  Flashing is the process of moving our program into the microcontroller's
  persistent memory. Once flashed, the microcontroller will execute the
  flashed program every time it is powered on.
],
ru: [
  Прошивка --- это процесс записи нашей программы в энергонезависимую
  память микроконтроллера. После прошивки микроконтроллер будет выполнять
  записанную программу каждый раз, когда его включают.
])

#tr(
en: [
  Our program will be the _only_ program in the microcontroller
  memory. By this I mean that there's nothing else running on the
  microcontroller: no OS, no "daemon", nothing. Our program has full
  control over the device.
],
ru: [
  Наша программа будет _единственной_ программой в памяти
  микроконтроллера. Я имею в виду, что на микроконтроллере больше ничего
  не работает: ни ОС, ни «демона», ничего. Наша программа полностью
  контролирует устройство.
])

#tr(
en: [
  Flashing the binary itself is quite simple, thanks to `cargo embed`.
],
ru: [
  Сама прошивка бинарника довольно проста благодаря `cargo embed`.
])

#tr(
en: [
  Before executing that command though, let's look into what it actually
  does. If you look at the side of your micro:bit with the USB connector
  facing upwards, you will notice that there are actually three black
  squares on there. The biggest one is a speaker. Another is our MCU we
  already talked about… but what purpose does the remaining one serve?
  This chip is _another_ MCU, an NRF52820 almost as powerful as the
  NRF52833 we will be programming! This chip has three main purposes:
  + Enable power and reset control of our NRF52833 MCU from the USB
    connector.
  + Provide a #link(<serial-port>)[serial to USB bridge]
    for our MCU.
  + Provide an interface for programming and debugging our NRF52833 (this
    is the relevant purpose for now).
],
ru: [
  Но прежде чем выполнить эту команду, посмотрим, что она на самом деле
  делает. Если повернуть micro:bit USB-разъёмом вверх, на нём можно
  увидеть три чёрных квадрата. Самый большой --- динамик. Другой --- наш
  уже упомянутый MCU… а для чего нужен третий? Этот чип --- _ещё один_
  MCU, NRF52820, почти такой же мощный, как NRF52833, который мы
  будем программировать! У этого чипа три основных назначения:
  + Управление питанием и сбросом нашего MCU NRF52833 через USB-разъём.
  + #link(<serial-port>)[Мост между последовательным портом и USB]
    для нашего MCU.
  + Интерфейс для прошивки и отладки нашего NRF52833 (это назначение
    сейчас важнее всего).
])

#tr(
en: [
  This chip acts as sort of bridge between our computer (to which it is
  connected via USB) and the MCU (to which it is connected via traces and
  communicates with using the SWD protocol). This bridge enables us to
  flash new binaries on to the MCU, inspect a program's state via a
  debugger and do other useful things.
],
ru: [
  Этот чип работает как мост между нашим компьютером (к которому он
  подключён по USB) и MCU (с которым он соединён дорожками и обменивается
  данными по протоколу SWD). Этот мост позволяет прошивать новые бинарники
  в MCU, проверять состояние программы с помощью отладчика и делать другие
  полезные вещи.
])

#tr(
en: [
  So lets flash it!
],
ru: [
  Ну что, прошьём!
])

```console
$ cargo embed --example init
  (...)
     Erasing sectors ✔ [00:00:00] [####################################################################################################################################################]  2.00KiB/ 2.00KiB @  4.21KiB/s (eta 0s )
 Programming pages   ✔ [00:00:00] [####################################################################################################################################################]  2.00KiB/ 2.00KiB @  2.71KiB/s (eta 0s )
    Finished flashing in 0.608s
```

#tr(
en: [
  You will notice that `cargo-embed` does not exit after outputting the
  last line. This is intended: you should not close `cargo-embed`, since
  we need it in this state for the next step --- debugging it!
  Furthermore, you will have noticed that `cargo build` and `cargo embed`
  are actually passed the same flags. This is because `cargo embed`
  actually executes the build and then flashes the resulting binary on to
  the chip. This means you can leave out the `cargo build` step in the
  future if you want to flash your code right away.
],
ru: [
  Вы заметите, что `cargo-embed` не завершается после вывода последней
  строки. Так и должно быть: не закрывайте `cargo-embed` --- в таком
  состоянии он понадобится на следующем шаге, то есть для отладки! Кроме
  того, вы, вероятно, заметили, что `cargo build` и `cargo embed`
  принимают одни и те же флаги. Это потому, что `cargo embed` сам
  запускает сборку, а затем прошивает получившийся бинарник в чип. Поэтому
  в будущем можно пропускать шаг `cargo build`, если хотите сразу прошить
  код.
])
