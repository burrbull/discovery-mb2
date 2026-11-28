#import "../../config.typ": *

#h1((
  en: [Polling sucks, actually],
  ru: [Опрос, честно говоря, никуда не годится],
), offset: whole)

#tr(
en: [
  Oh yeah, turn signals usually blink, right? How could we extend our
  program to blink the turn signal LED when a button is pressed. We know
  how to blink an LED from our Hello World program; we turn on the LED,
  wait for some time, and then turn it off. But how can we do this in our
  main loop while also checking for button presses? We could try something
  like this:
],
ru: [
  Ах да, поворотники обычно мигают, верно? Как бы нам расширить программу,
  чтобы светодиод-указатель мигал при нажатии кнопки? Мигание светодиода
  мы уже знаем по программе Hello World: включаем светодиод, ждём
  некоторое время, потом выключаем. Но как сделать это в главном цикле и
  при этом проверять нажатия кнопок? Можно попробовать так:
])

#raw(block: true, lang: "rust",
"    loop {
        if button_a.is_low().unwrap() {
            // " + ts(
              en: "Blink left arrow",
              ru: "Мигаем левой стрелкой",
            ) + "
            display.show(&LEFT_ARROW);
            timer.delay_ms(500_u32);
            display.show(&BLANK);
            timer.delay_ms(500_u32);
        } else if button_b.is_low().unwrap() {
            // " + ts(
              en: "Blink right arrow",
              ru: "Мигаем правой стрелкой",
            ) + "
            display.show(&RIGHT_ARROW);
            timer.delay_ms(500_u32);
            display.show(&BLANK);
            timer.delay_ms(500_u32);
        } else {
            display.show(&BLANK);
        }
        timer.delay_ms(10_u32);
    }
")

#tr(
en: [
  Can you see the problem? We're trying to do two things at once here:
  + Check for button presses
  + Blink the LED
],
ru: [
  Видите проблему? Здесь мы пытаемся делать две вещи одновременно:
  + Проверять нажатия кнопок
  + Мигать светодиодом
])

#tr(
en: [
  But the processor can only do one thing at a time. If we press a button
  during the blink delay, the processor won't be able to respond until the
  delay is over and the loop starts again. As a result, we get a
  barely-responsive program (try for yourself and see how slow the button
  is).
],
ru: [
  Но процессор может делать только одно дело за раз. Если нажать кнопку во
  время паузы мигания, процессор не сможет отреагировать, пока пауза не
  закончится и цикл не начнётся заново. В итоге программа почти не
  реагирует (попробуйте сами и оцените, насколько медленно срабатывает
  кнопка).
])

#tr(
en: [
  A "smarter" program would know that the processor isn't actually doing
  anything while the blink delay is running. The program could very well
  do other things while waiting for the delay to finish --- namely,
  checking for button presses.
],
ru: [
  Более «умная» программа понимала бы, что во время паузы мигания
  процессор на самом деле ничего не делает. Пока программа ждёт окончания
  паузы, она вполне может заниматься другими делами, а именно проверять
  нажатия кнопок.
])

= #tr(
  en: [Superloops],
  ru: [Суперциклы],
)

#tr(
en: [
  The term _superloop_ in embedded systems is used to refer to a main
  control loop that does a bunch of things in sequence. It's the natural
  extension of the simple control flow we've been using so far. To handle
  logic that could be perceived as multiple things happening at once, we
  need to be a bit more clever in how we structure the program so that we
  can be reasonably responsive to events.
],
ru: [
  Термин _суперцикл_ (superloop) во встраиваемых системах обозначает
  главный управляющий цикл, который последовательно выполняет множество
  действий. Это естественное развитие простого потока управления, которым
  мы пользовались до сих пор. Чтобы обрабатывать логику, которая может
  восприниматься как несколько одновременно происходящих дел, нужно
  немного поумнее структурировать программу, чтобы достаточно быстро
  реагировать на события.
])

#tr(
en: [
  In the case of our turn signal program, where we want to blink the LEDs
  when a button is pressed, and be quick to stop blinking when the button
  is released, we can create a "state machine" to represent the various
  states of the program. We have three states for the buttons:
  + No button is pressed
  + Button A is pressed
  + Button B is pressed
],
ru: [
  В случае нашей программы-поворотника, где нужно мигать светодиодами при
  нажатии кнопки и быстро прекращать мигание, когда кнопку отпускают,
  можно создать «конечный автомат» (state machine), который описывает
  различные состояния программы. Для кнопок у нас три состояния:
  + Ни одна кнопка не нажата
  + Нажата кнопка A
  + Нажата кнопка B
])

#tr(
en: [
  We also have three states for the display:
  + No LEDs are on
  + We are in the active blink state for the display (the LEDs are on)
  + We are in the inactive blink state for the display (the LEDs are off
    and waiting to be turned on once the blinking period is over)
],
ru: [
  Для дисплея тоже есть три состояния:
  + Ни один светодиод не горит
  + Дисплей в активной фазе мигания (светодиоды горят)
  + Дисплей в неактивной фазе мигания (светодиоды погашены и ждут, когда
    закончится период мигания, чтобы снова загореться)
])

#tr(
en: [
  Since we need to ensure responsiveness, we have to combine these
  different states. To fully represent all states of our program, we would
  have the following:
  + No button is pressed
  + Button A is pressed, and we are in the active blink state (the left
    arrow is showing on the display)
  + Button A is pressed, and we are in the inactive blink state (nothing
    is showing on the display)
  + Button B is pressed, and we are in the active blink state (the right
    arrow is showing on the display)
  + Button B is pressed, and we are in the inactive blink state (nothing
    is showing on the display)
],
ru: [
  Поскольку важно сохранить отзывчивость, эти состояния нужно объединить.
  Чтобы полностью описать все состояния программы, получим следующее:
  + Ни одна кнопка не нажата
  + Нажата кнопка A, и дисплей в активной фазе мигания (на дисплее
    показана стрелка влево)
  + Нажата кнопка A, и дисплей в неактивной фазе мигания (на дисплее
    ничего не показано)
  + Нажата кнопка B, и дисплей в активной фазе мигания (на дисплее
    показана стрелка вправо)
  + Нажата кнопка B, и дисплей в неактивной фазе мигания (на дисплее
    ничего не показано)
])

#tr(
en: [
  When either button is first pressed, and we transition from state (1) to
  either state (2) or (4), we will initialize a timer counter that counts
  up starting from the moment a button is pressed. When the timer reaches
  some threshold amount (like half a second) and the buttons are still
  pressed, we will then transition to state (3) or (5), respectively, and
  reinitialize the timer counter. When the timer again reaches some
  threshold amount, we will transition back to state (2) or (4),
  respectively. If at any time during states (2), (3), (4), or (5) we see
  that the button is no longer pressed, we transition back to state (1).
],
ru: [
  Когда какая-либо кнопка впервые нажимается и мы переходим из состояния
  (1) в состояние (2) или (4), запускаем счётчик таймера, который
  отсчитывает время с момента нажатия. Когда таймер достигает порога
  (например, полсекунды), а кнопка всё ещё нажата, переходим,
  соответственно, в состояние (3) или (5) и заново инициализируем счётчик.
  Когда таймер снова достигает порога, возвращаемся в состояние (2) или
  (4) соответственно. Если в любой момент в состояниях (2), (3), (4) или
  (5) кнопка оказывается отпущенной, переходим обратно в состояние (1).
])

#tr(
en: [
  Our main superloop control flow will repeatedly poll the buttons,
  compare our current timer counter (if we have one) to a threshold, and
  change states if any of the above conditions are met.
],
ru: [
  Главный поток управления суперцикла будет многократно опрашивать кнопки,
  сравнивать текущее значение счётчика таймера (если он есть) с порогом и
  менять состояния, если выполняется одно из перечисленных условий.
])

#tr(
en: [
  We have implemented this superloop as a demonstration
  (`examples/blink-held.rs`), but with the state machine simplified only
  to blink an LED when button A is held.
],
ru: [
  Мы реализовали этот суперцикл в качестве демонстрации
  (`examples/blink-held.rs`), но упростили конечный автомат: светодиод
  мигает только тогда, когда удерживается кнопка A.
])

#insert-code(read("examples/blink-held.rs"))

#tr(
en: [
  This is still a bit complex. The 10ms loop delay is more than adequate
  to catch button changes.
],
ru: [
  Это всё ещё немного сложно. Задержки в 10 мс в цикле вполне достаточно,
  чтобы заметить изменения состояния кнопок.
])

#tr(
en: [
  Superloops work and are often used in embedded systems, but the
  programmer has to be careful to maintain a high degree of responsiveness
  to events. Note how our superloop program is different from the previous
  simple polling example. Any state transition step in the superloop as
  written above should take a fairly small amount of time (e.g.~we no
  longer have delays that could block the processor for long periods of
  time and cause us to miss any events). It's not always easy to transform
  a simple polling program into a superloop where all state transitions
  are quick and relatively non-blocking, and in these cases, we will have
  the rely on alternative techniques for handling the different events
  being executed at the same time.
],
ru: [
  Суперциклы работают и часто используются во встраиваемых системах, но
  программисту нужно внимательно следить за тем, чтобы сохранять высокую
  отзывчивость на события. Обратите внимание, чем наша программа с
  суперциклом отличается от предыдущего простого примера с опросом. Любой
  шаг перехода между состояниями в суперцикле, как он написан выше, должен
  занимать относительно мало времени (например, здесь уже нет задержек,
  которые могли бы надолго заблокировать процессор и привести к пропуску
  событий). Не всегда легко превратить простую программу с опросом в
  суперцикл, в котором все переходы между состояниями быстрые и
  практически не блокируют выполнение. В таких случаях придётся полагаться
  на альтернативные техники обработки разных событий, которые происходят
  одновременно.
])

= #tr(
  en: [Concurrency],
  ru: [Конкурентность],
)

#tr(
en: [
  Doing multiple things at once is called _concurrent_ programming.
  Concurrency shows up in many places in programming, but especially in
  embedded systems. There's a whole host of techniques for implementing
  systems that interact with peripherals while maintaining a high degree
  of responsiveness (e.g.~interrupt handling, cooperative multitasking,
  event queues, etc.). We'll explore some of these in later chapters.
],
ru: [
  Выполнение нескольких дел одновременно называют _конкурентным_
  программированием. Конкурентность встречается во многих областях
  программирования, но особенно часто --- во встраиваемых системах.
  Существует целый набор техник для построения систем, которые
  взаимодействуют с периферией и при этом сохраняют высокую отзывчивость
  (например, обработка прерываний, кооперативная многозадачность, очереди
  событий и т. д.). Некоторые из них мы рассмотрим в следующих главах.
])

#let url_concurrency = "https://docs.rust-embedded.org/book/concurrency/index.html"
#tr(
en: [
  There is a good introduction to concurrency in an embedded context
  #link(url_concurrency)[here] that you might read through before proceeding.
],
ru: [
  Хорошее введение в конкурентность во встраиваемом контексте есть
  #link(url_concurrency)[здесь];
  перед тем как двигаться дальше, его стоит прочитать.
])

#tr(
en: [
  For now, let's take a deeper look into what's happening when we call
  `button_a.is_low()` or `display_pins.row1.set_high()`.
],
ru: [
  А пока давайте внимательнее посмотрим, что происходит, когда мы вызываем
  `button_a.is_low()` или `display_pins.row1.set_high()`.
])
