#import "../../config.typ": *

#h1((en: [The challenge]),
  offset: whole
)

#tr(
en: [
  You are now well armed to face our challenge! Again, your application
  should look like this:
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
])

#tr(
en: [
  Got it?
])
