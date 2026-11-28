#import "../../config.typ": *

#h1((
  en: [Polling],
  ru: [Опрос],
), offset: whole)

#tr(
en: [
  Now that we've learned how to read GPIO inputs, let's consider how we
  might use these reads practically. Suppose we want our program to turn
  on an LED when Button A is pressed and turn it off when Button B is
  pressed. We can do this by polling the state of both buttons in a loop,
  and responding accordingly when a button is read to be pressed. Here's
  how we might write this program:
],
ru: [
  Теперь, когда мы научились читать входы GPIO, подумаем, как это можно
  применить на практике. Допустим, мы хотим, чтобы программа включала
  светодиод при нажатии Button A и выключала его при нажатии Button B. Это
  можно сделать, опрашивая состояние обеих кнопок в цикле и реагируя,
  когда одна из них оказывается нажатой. Вот как мог бы выглядеть такой
  код:
])

#insert-code(read("examples/polling-led-toggle.rs"))

#tr(
en: [
  This method of repeatedly checking inputs in a loop is called polling.
  When we check the state of some input, we say we are _polling_ that
  input. In this case, we are polling both Button A and Button B.
],
ru: [
  Такой способ --- многократно проверять входы в цикле --- называется
  опросом (polling). Когда мы проверяем состояние какого-либо входа,
  говорим, что _опрашиваем_ этот вход. В данном случае мы опрашиваем
  и Button A, и Button B.
])

#tr(
en: [
  Polling is simple but allows us to do interesting things based on the
  external world. For all of our device's inputs, we can "poll" them in a
  loop, and respond to the results in some way, one by one. This kind of
  method is very conceptually simple and is a good starting point for many
  projects. We'll soon find out why polling might not be the best method
  for all (or even most) cases, but let's try it out first.
],
ru: [
  Опрос прост, но позволяет делать интересные вещи, основанные на внешнем
  мире. Для всех входов устройства мы можем по очереди «опрашивать» их в
  цикле и каким-то образом реагировать на результат. Этот метод очень
  прост концептуально и хорошо подходит как отправная точка для многих
  проектов. Вскоре мы увидим, почему опрос может не быть лучшим методом
  для всех (или даже большинства) случаев, но сначала попробуем его в
  деле.
])

#tr(
en: [
  *Note* "Polling" is often used on two levels of granularity. At
  one level, "polling" is used to refer to asking (once) what the state of
  an input is. At a higher level, "polling", or perhaps "polling in a
  loop", is used to refer to asking (repeatedly) what the state of an
  input is in a simple control flow like the one we used above. This kind
  of use of the word to refer to a control flow is used only in the
  simplest of programs, and seldom used in production (it's not practical
  as we'll soon see), so generally when embedded engineers talk about
  polling, they mean the former, i.e.~to ask (once) what the state of an
  input is.
],
ru: [
  *Примечание*. Слово «опрос» (polling) используется на двух
  уровнях детализации. На одном уровне «опрос» означает однократный запрос
  состояния входа. На более высоком уровне «опрос», или «опрос в цикле»,
  означает многократный запрос состояния входа в простом потоке
  управления, таком как показанный выше. Такое употребление слова для
  обозначения потока управления встречается только в самых простых
  программах и редко применяется в реальных проектах (как мы вскоре
  увидим, это непрактично). Поэтому, когда инженеры встраиваемых систем
  говорят об опросе, обычно имеют в виду первое: однократный запрос
  состояния входа.
])
