#import "../../config.typ": *

#h1((
  en: [The Challenge],
  ru: [Задание],
), offset: whole)

#tr(
en: [
  Let's make the MB2 into a siren! But not just any siren --- an
  interrupt-driven siren. That way we can turn the siren on and the rest
  of our program can run on, ignoring it.
],
ru: [
  Давайте превратим MB2 в сирену! Но не в какую-нибудь сирену, а в сирену,
  управляемую прерываниями. Тогда мы сможем включить сирену, а остальная
  программа будет продолжать работать, не обращая на неё внимания.
])

#tr(
en: [
  Make your siren sweep the pitch from 440Hz to 660Hz and back over a
  one-second period. The main program should start the siren, then print a
  ten-second countdown from 10 to 1, then stop the siren and print
  "launch!". The main program should not mess with the siren during
  countdown --- it should just be interrupt-driven.
],
ru: [
  Заставьте сирену плавно менять высоту тона от 440 Гц до 660 Гц и обратно
  за период в одну секунду. Основная программа должна запустить сирену,
  затем вывести десятисекундный обратный отсчёт от 10 до 1, затем
  остановить сирену и вывести «launch!». Во время отсчёта основная
  программа не должна вмешиваться в работу сирены: она должна управляться
  только прерываниями.
])

#tr(
en: [
  _Hint_: I found it easiest to use a global locked `Siren` struct
  that owned the state of the siren and the peripherals it needed to
  operate.
],
ru: [
  _Подсказка_: мне было проще всего использовать глобальную
  блокируемую структуру `Siren`, которая владела состоянием сирены и
  периферией, нужной для её работы.
])

#tr(
en: [
  This is a fancy program that introduces a lot of new ideas. Don't be
  surprised if it takes you a bit to figure it out.
],
ru: [
  Это сложная программа, в которой используется много новых идей. Не
  удивляйтесь, если на её разбор уйдёт некоторое время.
])
