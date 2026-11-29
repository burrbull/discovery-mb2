#import "../../config.typ": *

#h1((
  en: [The MB2 Speaker],
  ru: [Динамик MB2],
), offset: whole)

#tr(
en: [
  Your MB2 has a built-in speaker --- the large black square device
  labeled "SPEAKER" in the middle of the back of the board.
],
ru: [
  На вашем MB2 есть встроенный динамик --- большое чёрное квадратное
  устройство с надписью «SPEAKER» в центре обратной стороны платы.
])

#tr(
en: [
  The speaker works by moving air in response to a GPIO pin: when the
  speaker pin is high (3.3V) a diaphragm inside --- the "speaker cone" ---
  is pushed all the way out; when the speaker pin is low (GND) it is
  pulled all the way back in. As air is pushed out and sucked back in, it
  flows in and out of the tiny rectangular hole --- the "speaker port" ---
  on the side of the device. Do this fast enough, and the pressure changes
  will make a sound.
],
ru: [
  Динамик работает так: он перемещает воздух в ответ на сигнал с
  GPIO-вывода. Когда вывод динамика в высоком уровне (3,3 В), внутренняя
  диафрагма --- «конус динамика» --- выдвигается полностью наружу; когда
  вывод в низком уровне (GND), конус втягивается полностью внутрь. Когда
  воздух выталкивается наружу и втягивается обратно, он проходит через
  маленькое прямоугольное отверстие --- «порт динамика» --- на боковой
  стороне устройства. Если делать это достаточно быстро, перепады давления
  создадут звук.
])

#let (src, alt) = (
  "../assets/speaker.svg",
  ts(
    en: "Speaker",
    ru: "Динамик",
  )
)
#if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
    height: 350,
    class: "white_bg",
  )
} else {
  figure(
    image(
      src,
      height: 20em,
    ),
    caption: alt,
  )
}

#tr(
en: [
  With the right hardware driving it, this speaker cone could actually be
  moved to any position in its range with an appropriate current. This
  would allow fairly good reproduction of any sound, like a "normal"
  speaker. Unfortunately, limitations in the MB2 hardware controlling the
  speaker mean that only the full-in and full-out positions are readily
  available.
],
ru: [
  При правильной схеме управления этот конус динамика можно было бы
  переместить в любое положение в своём диапазоне с помощью
  соответствующего тока. Это позволило бы довольно хорошо воспроизводить
  любой звук, как у «обычного» динамика. К сожалению, ограничения
  аппаратуры MB2, управляющей динамиком, означают, что доступны только
  крайние положения --- полностью внутрь и полностью наружу.
])

#tr(
en: [
  Let's push the speaker cone out and then in 220 times per second. This
  will produce a "square" 220-cycles-per-second pressure wave. The unit
  "cycles-per-second" is Hertz; we will be producing a 220Hz tone (a
  musical "A3"), which is not unpleasant on this shrill speaker.
],
ru: [
  Давайте выталкивать конус динамика наружу и внутрь 220 раз в секунду.
  Это создаст «квадратную» волну давления с 220 циклами в секунду. Единица
  «циклов в секунду» --- герц; мы получим тон 220 Гц (музыкальная нота
  «ля» малой октавы, A3), который на этом пронзительном динамике звучит
  неплохо.
])

#tr(
en: [
  We'll make our tone play for five seconds and then stop. It is important
  to remember that our program lives in flash on the MB2 --- the tone will
  start up again each time we reset or even power on the MB2. If we let
  the tone run forever, this behavior can rapidly become quite annoying.
],
ru: [
  Мы сделаем так, чтобы тон звучал пять секунд, а затем прекратился. Важно
  помнить, что наша программа хранится во флеш-памяти MB2: тон будет
  начинаться снова при каждом сбросе или даже включении MB2. Если
  позволить тону звучать вечно, такое поведение быстро станет очень
  раздражающим.
])

#tr(
en: [
  Here's the code (`examples/square-wave.rs`).
],
ru: [
  Вот код (`examples/square-wave.rs`).
])

#insert-code(read("examples/square-wave.rs"))
