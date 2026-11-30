#import "../../config.typ": *

#h1((
  en: [The challenge],
  ru: [Задание],
))

#tr(
en: [
  To keep the software simple, we will assume that you punch with the
  board parallel to the ground. To measure the magnitude of your punch,
  you'd need to take into account both X and Y acceleration (while
  ignoring Z since it just reflects gravity). To make things even easier,
  we will assume that you hold the board with the B button close to you
  and the A button farther away, then punch away from yourself. This means
  that you are punching in the positive X direction.
],
ru: [
  Чтобы программа оставалась простой, будем считать, что вы бьёте, держа
  плату параллельно земле. Чтобы измерить силу удара, пришлось бы
  учитывать и ускорение по X, и по Y (а ось Z можно игнорировать, так как
  она отражает только гравитацию). Чтобы упростить задачу ещё больше,
  будем считать, что плату держат кнопкой B к себе, а кнопкой A --- от
  себя, и бьют от себя. Значит, вы бьёте в положительном направлении оси X.
])

#let (src, alt) = (
  "../assets/mb2-punch-axis.svg",
  ts(
    en: "Punch Direction",
    ru: "Направление удара",
  )
)
#if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
    width: 500,
    class: "white_bg",
  )
} else {
  figure(
    image(
      src,
      width: 28.4em,
    ),
    caption: alt,
  )
}

#tr(
en: [
  Here's what the punch-o-meter must do:
  - By default, the app is not "observing" the acceleration of the board.
  - When a significant X acceleration is detected (i.e.~the acceleration
    goes above some threshold), the app should start a new measurement.
  - During that measurement interval, the app should keep track of the
    maximum acceleration observed
  - After the measurement interval ends, the app must report the maximum
    acceleration observed. You can report the value using the `rprintln!`
    macro.
],
ru: [
  Вот что должен делать измеритель удара:
  - По умолчанию приложение не «следит» за ускорением платы.
  - Когда обнаружено значительное ускорение по X (то есть ускорение
    превышает некоторый порог), приложение должно начать новое измерение.
  - В течение этого интервала измерения приложение должно отслеживать
    максимальное наблюдаемое ускорение.
  - По окончании интервала приложение должно вывести максимальное
    наблюдаемое ускорение. Значение можно вывести с помощью макроса
    `rprintln!`.
])

#tr(
en: [
  Give it a try and let me know how hard you can punch `;-)`.
],
ru: [
  Попробуйте и скажите мне, как сильно вы умеете бить `;-)`.
])

#let ln_set_accel_scale = link("https://docs.rs/lsm303agr/1.1.0/lsm303agr/struct.Lsm303agr.html#method.set_accel_scale")[`set_accel_scale`]
#quote(block: true)[
#tr(
en: [
  *NOTE* There is an additional API that should be useful for this
  task that we haven't discussed yet: the #ln_set_accel_scale
  one which you need to measure high g values.
],
ru: [
  *ПРИМЕЧАНИЕ* Для этой задачи должен пригодиться ещё один API, о
  котором мы пока не говорили: #ln_set_accel_scale.
  Он нужен, чтобы измерять большие значения g.
])
]
