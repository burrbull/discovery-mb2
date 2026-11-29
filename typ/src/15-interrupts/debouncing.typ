#import "../../config.typ": *

#h1((
  en: [Debouncing],
  ru: [Устранение дребезга],
), offset: whole)

#tr(
en: [
  As I mentioned in the last section, hardware can be a little… special.
  This is definitely the case for the buttons on the MB2, and really for
  almost any pushbutton or switch in almost any system. If you are seeing
  several interrupts for a single keypress, it is probably the result of
  what is known as switch "bouncing". This is literally what the name
  implies: as the electrical contacts of the switch come together, they
  may bounce apart and then recontact several times rather quickly before
  establishing a solid connection. Unfortunately, our microprocessor is
  _very_ fast by mechanical standards: each one of these bounces
  makes a new interrupt.
],
ru: [
  Как я упоминал в предыдущем разделе, аппаратура может быть немного…
  особенной. Это точно относится к кнопкам MB2, да и вообще почти к любой
  кнопке или переключателю почти в любой системе. Если вы видите несколько
  прерываний для одного нажатия, скорее всего, это результат так
  называемого «дребезга» контактов (switch bouncing). Название говорит
  само за себя: когда электрические контакты переключателя смыкаются, они
  могут отскакивать, снова и снова замыкаясь за очень короткое время,
  прежде чем установится надёжное соединение. К сожалению, наш
  микропроцессор _очень_ быстр по механическим меркам: каждый такой
  отскок порождает новое прерывание.
])

#tr(
en: [
  To "debounce" the switch, you need to _not_ process button press
  interrupts for a short time after you receive one. 50-100ms is typically
  a good debounce interval. Debounce timing seems hard: you definitely
  don't want to spin in an interrupt handler, and yet it would be hard to
  deal with this in the main program.
],
ru: [
  Чтобы «устранить дребезг» (debounce) переключателя, нужно _не_
  обрабатывать прерывания от нажатия кнопки в течение короткого времени
  после того, как получили одно. Обычно хорошим интервалом подавления
  дребезга считаются 50--100 мс. Подобрать время подавления дребезга
  непросто: в обработчике прерывания точно не стоит крутиться в ожидании,
  а разбираться с этим в основной программе было бы трудно.
])

#tr(
en: [
  The solution comes through another form of hardware concurrency: the
  `TIMER` peripheral we have used a bunch already. You can set the timer
  when a "good" button interrupt is received, and not respond to further
  interrupts for that button until the timer peripheral has counted enough
  time off. The timers in `nrf-hal` come configured with a 32-bit count
  value and a "tick rate" of 1 MHz: a million ticks per second. For a
  100ms debounce, just let the timer count off 100,000 ticks. Anytime the
  button interrupt handler sees that the timer is running, it can just do
  nothing.
],
ru: [
  Решение приходит через ещё одну форму аппаратной конкурентности: через
  `TIMER`, которым мы уже много раз пользовались. Можно запустить таймер,
  когда получено «хорошее» прерывание от кнопки, и не реагировать на
  дальнейшие прерывания от этой кнопки, пока периферия таймера не
  отсчитает достаточно времени. Таймеры в `nrf-hal` настроены с 32-битным
  счётчиком и «частотой тиков» 1 МГц: миллион тиков в секунду. Для
  подавления дребезга в 100 мс достаточно, чтобы таймер отсчитал 100 000
  тиков. Всякий раз, когда обработчик прерывания кнопки видит, что таймер
  запущен, он может просто ничего не делать.
])

#tr(
en: [
  The implementation of all this can be seen in the next example
  (`examples/count-debounce.rs`). When you run the example you should see
  one count per button press.
],
ru: [
  Реализация всего этого показана в следующем примере
  (`examples/count-debounce.rs`). При запуске примера вы должны увидеть по
  одному счёту на каждое нажатие кнопки.
])

#insert-code(read("examples/count-debounce.rs"))

#tr(
en: [
  *NOTE* The buttons on the MB2 are a little fiddly: it's pretty
  easy to push one down enough to feel a "click" but not enough to
  actually make contact with the switch. I recommend using a fingernail to
  press the button when testing.
],
ru: [
  *ПРИМЕЧАНИЕ*. Кнопки MB2 немного капризны: очень легко нажать на
  кнопку достаточно, чтобы почувствовать «щелчок», но недостаточно, чтобы
  контакт действительно замкнулся. При тестировании рекомендую нажимать
  кнопку ногтем.
])
