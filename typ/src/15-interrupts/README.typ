#import "../../config.typ": *

#h1((
  en: [Interrupts],
  ru: [Прерывания],
))

#tr(
en: [
  So far, we've touched a bunch of hardware on the MB2. We've read out
  buttons, waited for timers, done serial communication, and talked to
  devices using I2C. Each of these things involved waiting for one or more
  peripherals to become ready. So far, our waiting was by "polling":
  repeatedly asking the peripheral if it's done yet, until it is.
],
ru: [
  До сих пор мы «потрогали» немало оборудования MB2. Мы считывали кнопки,
  ждали таймеры, выполняли последовательную связь и общались с
  устройствами по I2C. Во всех этих случаях нам приходилось ждать, пока
  одна или несколько периферийных схем будут готовы. До сих пор ожидание
  шло через «опрос» (polling): мы снова и снова спрашивали у периферии,
  готова ли она, пока та не станет готова.
])

#tr(
en: [
  Seeing as our microcontroller only has a single CPU core, it cannot do
  anything else while it waits. On top of that, a CPU core continuously
  polling a peripheral wastes power, and in a lot of applications, we
  can't have that. Can we do better?
],
ru: [
  Поскольку у нашего микроконтроллера всего одно ядро процессора, пока он
  ждёт, он не может делать ничего другого. К тому же ядро, которое
  непрерывно опрашивает периферию, тратит энергию впустую, а во многих
  приложениях так позволить себе нельзя. Можно ли сделать лучше?
])

#tr(
en: [
  Luckily, we can! While our little microcontroller can't compute things
  in parallel, it can easily switch between different tasks during
  execution, responding to events from the outside world. This switching
  is done using a feature called "interrupts".
],
ru: [
  Можно! Хотя наш маленький микроконтроллер не может вычислять
  параллельно, он легко переключается между разными задачами во время
  выполнения, реагируя на события внешнего мира. Такое переключение
  делается с помощью механизма «прерываний» (interrupts).
])

#tr(
en: [
  Interrupts are aptly named: they allow peripherals to actually interrupt
  the core program execution at any point in time. On our MB2's nRF52833,
  peripherals are connected to the core's Nested Vectored Interrupt
  Controller (NVIC). The NVIC can stop the CPU in its tracks, instruct it
  to go do something else, and once that's done, get the CPU back to what
  it was doing before it was interrupted. We'll cover the Nested and
  Vectored parts of the interrupt controller later: let's first focus on
  how the core switches tasks.
],
ru: [
  Название «прерывания» вполне оправдано: они позволяют периферии прервать
  выполнение основной программы в любой момент времени. В nRF52833 нашего
  MB2 периферия подключена к Nested Vectored Interrupt Controller (NVIC),
  вложенному векторному контроллеру прерываний ядра. NVIC может мгновенно
  остановить процессор, велеть ему заняться чем-то другим, а когда это
  закончится, вернуть процессор к тому, чем он занимался до прерывания. О
  словах «вложенный» и «векторный» в названии контроллера мы поговорим
  позже: сначала разберёмся, как ядро переключает задачи.
])

== #tr(
  en: [Handling Interrupts],
  ru: [Обработка прерываний],
)

#tr(
en: [
  The model of computation used by our NRF52833 is the one used by almost
  every modern CPU. Inside the CPU are "scratch-pad" storage locations
  known as "CPU registers". (Confusingly, these CPU registers are
  different from the "device registers" we discussed earlier in the
  #link(<registers>)[Registers] chapter.) To carry out a
  computation, the CPU typically loads values from memory to CPU
  registers, performs the computation using the register values, then
  stores the result back to memory. (This is known as a "load-store
  architecture".)
],
ru: [
  Модель вычислений, которую использует наш nRF52833, --- та же, что у
  почти всех современных процессоров. Внутри процессора есть ячейки
  «черновой» памяти, которые называются «регистрами процессора». (Путаницы
  добавляет то, что регистры процессора --- не то же самое, что «регистры
  устройства», о которых мы говорили в главе
  #link(<registers>)[Регистры].) Чтобы выполнить
  вычисление, процессор обычно загружает значения из памяти в регистры
  процессора, выполняет вычисление с их помощью, а затем сохраняет
  результат обратно в память. (Это известно как «архитектура
  загрузки-сохранения», load-store architecture.)
])

#tr(
en: [
  Everything about the computation the CPU is currently running is stored
  in the CPU registers. If the core is going to switch tasks, it must
  store the contents of the CPU registers somewhere so that the new task
  can use the registers as its own scratch-pad. When the new task is
  complete the CPU can then restore the register values and restart the
  old computation. Sure enough, that is exactly the first thing the core
  does in response to an interrupt request: it stops what it's doing
  immediately and stores the contents of the CPU registers on the stack.
],
ru: [
  Всё, что касается текущего вычисления, хранится в регистрах процессора.
  Если ядру нужно переключить задачу, оно должно где-то сохранить
  содержимое регистров процессора, чтобы новая задача могла использовать
  регистры как собственную черновую память. Когда новая задача закончится,
  процессор может восстановить значения регистров и продолжить прерванное
  вычисление. И действительно, именно это первое, что делает ядро в ответ
  на запрос прерывания: оно немедленно останавливает текущую работу и
  сохраняет содержимое регистров процессора в стеке.
])

#tr(
en: [
  The next step is actually jumping to the code that should be run in
  response to an interrupt. An Interrupt Service Routine (ISR), often
  referred to as an interrupt "handler", is a special function in your
  application code that gets called by the core in response to interrupts.
  An "interrupt table" in memory contains an "interrupt vector" for every
  possible interrupt: the interrupt vector indicates what ISR to call when
  a specific interrupt is received. We describe the details of ISR
  vectoring in the
  #link(<nvic-and-interrupt-priority>)[NVIC and Interrupt Priority] section.
],
ru: [
  Следующий шаг --- переход к коду, который должен выполниться в ответ на
  прерывание. Служебная подпрограмма прерывания (Interrupt Service
  Routine, ISR), которую часто называют обработчиком прерывания (interrupt
  «handler»), --- это особая функция в коде вашего приложения, которую
  ядро вызывает в ответ на прерывания. В памяти есть «таблица прерываний»,
  которая содержит «вектор прерывания» для каждого возможного прерывания:
  вектор указывает, какую ISR вызвать при получении конкретного
  прерывания. Подробности о том, как выбирается ISR, описаны в разделе
  #link(<nvic-and-interrupt-priority>)[NVIC и приоритеты прерываний].
])

#tr(
en: [
  An ISR function "returns" using a special return-from-interrupt machine
  instruction that causes the CPU to restore the CPU registers and jump
  back to where it was before the ISR was called.
],
ru: [
  ISR «возвращает управление» с помощью специальной машинной инструкции
  возврата из прерывания, которая заставляет процессор восстановить
  регистры процессора и вернуться к тому месту, откуда была вызвана ISR.
])

= #tr(
  en: [Poke The MB2],
  ru: [Ткнём в MB2],
)

#tr(
en: [
  Let's define an ISR and configure an interrupt to "poke" the MB2 when
  Button A is pressed (`examples/poke.rs`). The board will respond by
  saying "ouch" and panicking.
],
ru: [
  Определим ISR и настроим прерывание, которое будет «тыкать» MB2 при
  нажатии Button A (`examples/poke.rs`). Плата ответит фразой «ouch» и
  запаникует.
])

#insert-code(read("examples/poke.rs"))

#tr(
en: [
  The ISR handler function is "special". The name `GPIOTE` is required
  here, indicating that this ISR should be stored at the entry for the
  `GPIOTE` interrupt in the interrupt table.
],
ru: [
  Функция-обработчик ISR «особенная». Имя `GPIOTE` здесь обязательно: оно
  указывает, что эта ISR должна быть записана в место для прерывания
  `GPIOTE` в таблице прерываний.
])

#let url_macros = "https://doc.rust-lang.org/book/ch20-05-macros.html"
#tr(
en: [
  The `#[interrupt]` decoration is used at compile time to mark a function
  to be treated specially as an ISR. (This is a "proc macro": you can read
  more about it in the #link(url_macros)[Rust book] if you wish.)
],
ru: [
  Атрибут `#[interrupt]` используется на этапе компиляции, чтобы пометить
  функцию как ISR, которую нужно обрабатывать особым образом. (Это
  «процедурный макрос» (proc macro): подробнее о нём можно прочитать в
  #link(url_macros)[книге по Rust], если хотите.)
])

#let url_playground = "https://play.rust-lang.org/?version=stable&mode=debug&edition=2024"
#tr(
en: [
  Essentially, a "proc macro" translates source code into other source
  code. If you are curious as to what any particular macro use translates
  into, you could expand that macro invocation. You can do this by using
  either the Tools in the
  #link(url_playground)[Rust Playground]
  or the "rust-analyzer: Expand macro" command in your IDE.
],
ru: [
  По сути, «процедурный макрос» превращает исходный код в другой исходный
  код. Если вам интересно, во что превращается конкретный вызов макроса,
  его можно раскрыть. Для этого можно воспользоваться инструментами в
  #link(url_playground)[Rust Playground]
  или командой «rust-analyzer: Expand macro» в вашей IDE.
])

#tr(
en: [
  Marking a function with `#[interrupt]` implies several special things
  about the function:
  - The compiler will check that the function takes no arguments and
    returns no value (or never returns). The CPU has no arguments to
    provide to an ISR, and no place to put a return value from the ISR.
    This is because interrupt handlers have their own call stack (at least
    _conceptually_ if not always in practice).
  - A vector to this function (that is a function pointer) will be placed
    at the location in the interrupt table which corresponds to the
    function's name.
  - The compiler will prevent directly calling the ISR from normal code.
],
ru: [
  Пометка функции атрибутом `#[interrupt]` подразумевает для неё несколько
  особых вещей:
  - Компилятор проверит, что функция не принимает аргументов и не
    возвращает значение (или никогда не возвращает управление). У
    процессора нет аргументов, которые можно передать ISR, и нет места,
    куда можно вернуть значение из ISR. Всё потому, что у обработчиков
    прерываний собственный стек вызовов (по крайней мере,
    _концептуально_, хотя на практике не всегда).
  - Указатель на эту функцию (то есть адрес функции) будет помещён в
    таблицу прерываний в позицию, которая соответствует имени функции.
  - Компилятор не даст вызывать ISR напрямую из обычного кода.
])

#tr(
en: [
  There are two steps to configure the interrupt. First, the GPIOTE must
  be set up to generate an interrupt when the pin connected to Button A
  goes from high to low voltage. Second, the NVIC must be configured to
  allow the interrupt. Order matters a bit: doing things in the "wrong"
  order may generate an interrupt before you are ready to handle it.
],
ru: [
  Для настройки прерывания есть два шага. Сначала GPIOTE нужно настроить
  так, чтобы он генерировал прерывание, когда вывод, подключённый к Button
  A, переходит из высокого уровня напряжения в низкий. Затем NVIC нужно
  настроить так, чтобы он разрешал это прерывание. Порядок важен: если
  сделать всё в «неправильном» порядке, прерывание может возникнуть
  раньше, чем вы будете к нему готовы.
])

#tr(
en: [
  *Note* As with most microcontrollers, there is a lot of
  flexibility in when the GPIOTE can generate an interrupt. Interrupts can
  be generated on low-to-high pin transition, high-to-low (as here), any
  change ("edge"), when low, or when high. On the nRF52833, interrupts
  generate an event that must be manually cleared in the ISR to ensure
  that the ISR is not called a second time for the same interrupt. Other
  microcontrollers may work a little differently --- you should read Rust
  crate and microcontroller documentation to understand the details on a
  different board.
],
ru: [
  *Примечание*. Как и у большинства микроконтроллеров, у GPIOTE
  есть много гибкости в том, когда он может генерировать прерывание.
  Прерывания могут возникать при переходе вывода от низкого к высокому, от
  высокого к низкому (как здесь), при любом изменении («фронт»), когда
  вывод в низком уровне или когда в высоком. На nRF52833 прерывание
  генерирует событие, которое в ISR нужно сбросить вручную, иначе ISR
  будет вызвана повторно по тому же прерыванию. У других микроконтроллеров
  всё может работать немного иначе: чтобы разобраться в деталях для другой
  платы, читайте документацию крейта Rust и микроконтроллера.
])

#tr(
en: [
  When you push the A Button, you will see an "ouch" message and then a
  panic. Why does the interrupt handler call `panic!()`? Try commenting
  the `panic!()` call out and see what happens when you push the button.
  You will see "ouch" messages scroll off the screen. The NVIC records
  when an interrupt has been issued: that "event" is kept until it is
  explicitly cleared by the running program. Without the `panic!()`, when
  the interrupt handler returns the NVIC will (in this case) re-enable the
  interrupt, notice that there is still an interrupt event pending, and
  run the handler again. This will continue forever: each time the
  interrupt handler returns it will be called again. As we will see in a
  bit, the interrupt indication can be cleared from within the interrupt
  handler using the `reset_event()` peripheral method.
],
ru: [
  Когда вы нажимаете кнопку A, вы видите сообщение «ouch», а затем панику.
  Почему обработчик прерывания вызывает `panic!()`? Попробуйте
  закомментировать вызов `panic!()` и посмотрите, что произойдёт при
  нажатии кнопки. Вы увидите, как сообщения «ouch» бесконечно пролетают по
  экрану. NVIC запоминает, когда прерывание произошло: это «событие»
  сохраняется, пока программа явно его не сбросит. Без `panic!()` при
  возврате из обработчика прерывания NVIC (в этом случае) снова разрешит
  прерывание, заметит, что событие прерывания всё ещё ожидает обработки, и
  запустит обработчик снова. Так будет продолжаться вечно: каждый раз,
  когда обработчик прерывания возвращает управление, его вызовут снова.
  Как мы скоро увидим, индикацию прерывания можно сбросить внутри
  обработчика с помощью метода периферии `reset_event()`.
])

#tr(
en: [
  You may define ISRs for many different interrupt sources: when I2C is
  ready, when a timer expires, and on and on. Inside an ISR you can do
  pretty much anything you want, but it's good practice to keep the
  interrupt handlers short and quick.
],
ru: [
  Вы можете определить ISR для многих разных источников прерываний: когда
  готов I2C, когда истекает таймер и так далее. Внутри ISR можно делать
  почти всё что угодно, но хорошей практикой считается держать обработчики
  прерываний короткими и быстрыми.
])

#tr(
en: [
  Normally, once an ISR is complete the main program continues running
  just as it would have if the interrupt had not happened. This is a bit
  of a problem, though: how does your application notice that the ISR has
  run and done things? Seeing as an ISR doesn't have any input parameters
  or result, how can ISR code interact with application code?
],
ru: [
  Обычно после завершения ISR основная программа продолжает работать так,
  как работала бы, если бы прерывания не было. Но это немного проблема:
  как же ваше приложение узнает, что ISR выполнилась и что-то сделала? Раз
  у ISR нет входных параметров и результата, как код ISR может
  взаимодействовать с кодом приложения?
])
