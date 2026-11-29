#import "../../config.typ": *

#h1((
  en: [My Solution],
  ru: [Моё решение],
), offset: whole)

#tr(
en: [
  I found it a bit tricky to figure out how the interrupt handler should
  calculate the next interrupt time to keep the siren going. I ended up
  with a couple of state variables to keep track of whether the speaker
  pin was on or off (could have checked the hardware) and to keep track of
  what time the siren was at in its up-down cycle.
],
ru: [
  Мне было немного непросто понять, как обработчику прерывания вычислить
  время следующего прерывания, чтобы сирена продолжала звучать. В итоге я
  завёл пару переменных состояния: чтобы отслеживать, включён ли вывод
  динамика или выключен (можно было бы проверить и аппаратно), и чтобы
  отслеживать, на каком этапе цикла «вверх --- вниз» находится сирена.
])

#tr(
en: [
  My code contains all the details (`src/main.rs`).
],
ru: [
  Все подробности есть в моём коде (`src/main.rs`).
])

#insert-code(read("src/main.rs"))
