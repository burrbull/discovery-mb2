#import "../../config.typ": *

#h1((
  en: [Addendum: PWM],
  ru: [Дополнение: ШИМ],
), offset: whole)

#tr(
en: [
  One last note before we move on.
],
ru: [
  Последнее замечание, прежде чем двигаться дальше.
])

#tr(
en: [
  Interrupts are kind of expensive. The processor must finish or abort the
  currently-running instruction, then save enough state to restart
  execution, then call an interrupt handler. All this takes a few CPU
  cycles of precious runtime.
],
ru: [
  Прерывания довольно дороги. Процессор должен завершить или прервать
  текущую инструкцию, затем сохранить достаточно состояния, чтобы потом
  продолжить выполнение, и только потом вызвать обработчик прерывания. Всё
  это занимает несколько тактов процессора, то есть драгоценного времени
  работы.
])

#tr(
en: [
  The way the solution of the previous section is written, it will take
  two interrupts per cycle of speaker output. That's something like 1000
  interrupts per second. On a processor like our nRF52833, that works
  fine.
],
ru: [
  Решение предыдущего раздела написано так, что на каждый цикл выходного
  сигнала динамика приходится два прерывания. Это примерно тысяча
  прерываний в секунду. На таком процессоре, как наш nRF52833, это
  работает нормально.
])

#tr(
en: [
  The nRF52833 does have an on-board peripheral that could cut our siren's
  interrupt rate way down. The Pulse-Width Modulation (PWM) unit can,
  among other things, generate cycles on the speaker pin at a rate
  controlled by a PWM register. This could be used to generate the basic
  square wave used for our siren. We would still need an interrupt every
  time we wanted to change the frequency, but this might be more like 10
  interrupts per second than 1000.
],
ru: [
  У nRF52833 есть встроенная периферия, которая могла бы сильно снизить
  частоту прерываний сирены. Блок широтно-импульсной модуляции
  (Pulse-Width Modulation, PWM) может, среди прочего, генерировать циклы
  на выводе динамика с частотой, которую задаёт регистр PWM. Его можно
  использовать для генерации базовой квадратной волны для нашей сирены.
  Прерывание по-прежнему понадобилось бы каждый раз, когда мы захотим
  поменять частоту, но это было бы что-то вроде 10 прерываний в секунду
  вместо 1000.
])

#tr(
en: [
  I did not use the PWM unit in my solution. This was partly because I
  wanted to focus on interrupts. Another big reason, though, was that the
  nRF52833 PWM unit is pretty complicated and hard to understand. Getting
  something working a simple way in the tight bare-metal environment is
  always attractive.
],
ru: [
  Я не использовал блок PWM в своём решении. Отчасти потому, что хотел
  сосредоточиться на прерываниях. Ещё одна важная причина: блок PWM
  nRF52833 довольно сложен и трудно понимаем. Заставить что-то работать
  простым способом в суровом окружении «голого железа» всегда
  привлекательно.
])

#tr(
en: [
  If you are up for a challenge, I would encourage you to try using the
  PWM unit for your siren.
],
ru: [
  Если вы готовы к вызову, попробуйте использовать блок PWM для вашей
  сирены.
])
