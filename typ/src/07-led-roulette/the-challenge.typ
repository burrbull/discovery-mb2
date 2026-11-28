#import "../../config.typ": *

#h1((
  en: [The challenge],
  ru: [Задание],
), offset: whole)

#tr(
en: [
  You are now well armed to face our challenge! Again, your application
  should look like this:
],
ru: [
  Теперь у вас достаточно инструментов, чтобы справиться с заданием! Как и
  прежде, ваше приложение должно выглядеть так:
])

#if tgt == "html" {
  video(
    root_prefix + "../assets/roulette_fast.mp4",
    width: 500,
    loop: true,
    autoplay: true,
  )
}

#tr(
en: [
  If you can't exactly see what's happening here it is in a much slower
  version:
],
ru: [
  Если не получается толком разглядеть, что здесь происходит, вот версия
  намного медленнее:
])

#if tgt == "html" {
  video(
    root_prefix + "../assets/roulette_slow.mp4",
    width: 500,
    loop: true,
    autoplay: true,
  )
}

#tr(
en: [
  If you need a hint, `templates/solution.rs` provides a mostly-filled-out
  chunk of code to finish. I would suggest you try it on your own first,
  though: it should be doable by now…
],
ru: [
  Если нужна подсказка, в `templates/solution.rs` есть почти готовый
  фрагмент кода, который нужно доделать. Но я советую сначала попробовать
  самостоятельно: к этому моменту это уже должно быть по силам…
])

#tr(
en: [
  Got it?
],
ru: [
  Поняли?
])
