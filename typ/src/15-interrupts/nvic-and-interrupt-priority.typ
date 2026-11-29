#import "../../config.typ": *

#h1((
  en: [NVIC and Interrupt Priority],
  ru: [NVIC и приоритеты прерываний],
), offset: whole)
<nvic-and-interrupt-priority>

#tr(
en: [
  We've seen that interrupts make our processor immediately jump to
  another function in the code, but what's going on behind the scenes to
  allow this to happen? In this section we'll cover some technical details
  that won't be necessary for the rest of the book, so feel free to skip
  ahead if you're not interested.
],
ru: [
  Мы видели, что прерывания заставляют процессор мгновенно перейти к
  другой функции в коде, но что происходит за кулисами, чтобы это стало
  возможным? В этом разделе рассказаны технические детали, которые не
  понадобятся для остальной части книги, так что смело пропускайте его,
  если вам это не интересно.
])

== #tr(
  en: [The Interrupt Controller],
  ru: [Контроллер прерываний],
)

#tr(
en: [
  Interrupts allow the processor to respond to peripheral events such as a
  GPIO input pin changing state, a timer completing its cycle, or a UART
  receiving a new byte. The peripheral contains circuitry that notices the
  event and informs a dedicated interrupt-handling peripheral. On Arm
  processors, the interrupt-handling peripheral is called the NVIC --- the
  Nested Vector Interrupt Controller.
],
ru: [
  Прерывания позволяют процессору реагировать на события периферии,
  например на изменение состояния входного вывода GPIO, на завершение
  цикла таймера или на получение нового байта по UART. Периферия содержит
  схемы, которые замечают событие и сообщают о нём специальной периферии
  для обработки прерываний. В процессорах Arm эта периферия называется
  NVIC --- Nested Vector Interrupt Controller.
])

#quote(block: true)[
#tr(
en: [
  *NOTE* On other microcontroller architectures such as RISC-V the
  names and details discussed here will differ, but the underlying
  principles are generally very similar.
],
ru: [
  *ПРИМЕЧАНИЕ* В других архитектурах микроконтроллеров, например
  RISC-V, названия и детали, описанные здесь, будут отличаться, но базовые
  принципы, как правило, очень похожи.
])
]

#tr(
en: [
  The NVIC can receive requests to trigger an interrupt from many
  peripherals. It's even common for a peripheral to have multiple possible
  interrupts, for example a GPIO port having an interrupt for each pin, or
  a UART having both a "data received" and "data finished transmission"
  interrupt. The job of the NVIC is to prioritize these interrupts,
  remember which ones still need to be processed, and then cause the
  processor to run the relevant interrupt handler code.
],
ru: [
  NVIC может получать запросы на инициирование прерываний от многих
  периферийных устройств. Более того, у одной периферии часто бывает
  несколько возможных прерываний: например, у порта GPIO --- прерывание
  для каждого вывода, а у UART --- и прерывание «данные получены», и
  прерывание «передача завершена». Задача NVIC --- расставить эти
  прерывания по приоритету, запомнить, какие из них ещё нужно обработать,
  и заставить процессор выполнить соответствующий код обработчика.
])

== #tr(
  en: [Interrupt Priorities],
  ru: [Приоритеты прерываний],
)

#tr(
en: [
  The NVIC has a settable "priority" for each interrupt. Depending on its
  configuration, the NVIC can ensure the current interrupt is fully
  processed before a new one is executed, or it can "preempt" the
  processor in the middle of one interrupt in order to handle another
  that's higher priority.
],
ru: [
  У каждого прерывания в NVIC есть настраиваемый «приоритет». В
  зависимости от настроек NVIC может гарантировать, что текущее прерывание
  полностью обработается, прежде чем начнётся новое, или может «вытеснить»
  процессор из середины одного прерывания, чтобы обработать другое, с
  более высоким приоритетом.
])

#tr(
en: [
  Preemption allows processors to respond very quickly to critical events.
  For example, a robot controller might use low-priority interrupts to
  manage sending status information to the operator, but also take a
  high-priority interrupt when a sensor detects an imminent collision so
  that it can immediately stop moving the motors. You wouldn't want the
  robot to wait until it had finished sending a data packet to get around
  to stopping!
],
ru: [
  Вытеснение позволяет процессорам очень быстро реагировать на критические
  события. Например, контроллер робота может использовать прерывания
  низкого приоритета для отправки статусной информации оператору, но
  принять прерывание высокого приоритета, когда датчик обнаружит
  неминуемое столкновение, чтобы немедленно остановить моторы. Вы же не
  хотите, чтобы робот дождался окончания отправки пакета данных, прежде
  чем дойти до остановки!
])

#tr(
en: [
  If an equal-priority or lower-priority interrupt occurs during an ISR,
  it will be "pended": the NVIC will remember the new interrupt and run
  its ISR sometime after the current ISR completes. When an ISR function
  returns the NVIC looks to see if, while the ISR was running, other
  interrupts have happened that need to be handled. If so, the NVIC checks
  the interrupt table and calls the highest-priority ISR vectored there.
  Otherwise, the CPU returns to the running program.
],
ru: [
  Если во время ISR происходит прерывание того же или более низкого
  приоритета, оно «откладывается» (pended): NVIC запомнит новое прерывание
  и запустит его ISR где-то после завершения текущей ISR. Когда функция
  ISR возвращает управление, NVIC проверяет, не произошли ли за время её
  работы другие прерывания, которые нужно обработать. Если да, NVIC
  смотрит в таблицу прерываний и вызывает ту ISR, у которой наивысший
  приоритет из записанных там. Иначе процессор возвращается к выполняемой
  программе.
])

#tr(
en: [
  Note that if interrupts are disabled entirely, all incoming interrupts
  will be pended. Pending interrupts will be handled once interrupts are
  enabled again.w
],
ru: [
  Обратите внимание: если прерывания полностью отключены, все входящие
  прерывания будут отложены. Отложенные прерывания обработаются, когда
  прерывания снова будут включены.
])

#let ln_cortex_m_nvic = link("https://docs.rs/cortex-m/latest/cortex_m/peripheral/struct.NVIC.html")[`cortex-m`]
#let ln_rtic = link("https://rtic.rs/")[RTIC]
#tr(
en: [
  In embedded Rust, we can program the NVIC using the #ln_cortex_m_nvic
  crate, which provides methods to enable and disable (called `unmask` and
  `mask`) interrupts, set interrupt priorities, and trigger interrupts
  from software. Frameworks such as #ln_rtic can
  handle NVIC configuration for you, taking advantage of the NVIC's
  flexibility to provide convenient resource sharing and task management.
],
ru: [
  В embedded Rust NVIC можно программировать с помощью крейта
  #ln_cortex_m_nvic,
  который предоставляет методы для разрешения и запрета прерываний (их
  называют `unmask` и `mask`), для задания приоритетов прерываний и для
  инициирования прерываний программно. Такие фреймворки, как
  #ln_rtic, могут сами настраивать NVIC за вас,
  используя его гибкость для удобного разделения ресурсов и управления
  задачами.
])

#let url_arm_nvic = "https://developer.arm.com/documentation/ddi0337/e/Nested-Vectored-Interrupt-Controller/About-the-NVIC"
#tr(
en: [
  You can read more information about the NVIC in
  #link(url_arm_nvic)[Arm's documentation].
],
ru: [
  Подробнее о NVIC можно прочитать в
  #link(url_arm_nvic)[документации Arm].
])

== #tr(
  en: [The vector table],
  ru: [Таблица векторов],
)

#tr(
en: [
  When describing the NVIC, I said it could "cause the processor to run
  the relevant interrupt handler code". But how does that actually work?
],
ru: [
  Когда мы описывали NVIC, я сказал, что он может «заставить процессор
  выполнить код соответствующего обработчика прерывания». Но как это на
  самом деле работает?
])

#let url_ddi0403 = "https://developer.arm.com/documentation/ddi0403/latest"
#tr(
en: [
  First, we need some way for the processor to know which code to run for
  each interrupt. On Cortex-M processors, this involves a part of memory
  called the vector table. It is typically located at the very start of
  the flash memory that contains our code, which is reprogrammed every
  time we upload new code to our processor, and contains a list of
  addresses -- the locations in memory of every interrupt function. The
  specific layout of the start of memory is defined by Arm in the
  #link(url_ddi0403)[Architecture Reference Manual];
  for our purposes the important part is that bytes 64 through to 256
  contain the addresses of all 48 interrupt handlers for the nRF processor
  we use, four bytes per address. Each interrupt has a number, from 0 to 47.
  For example, `TIMER0` is interrupt number 8, and so bytes 96 to 100
  contain the four-byte address of its interrupt handler. When the NVIC
  tells the processor to handle interrupt number 8, the CPU reads the
  address stored in those bytes and jumps execution to it.
],
ru: [
  Во-первых, процессору нужен способ узнать, какой код выполнять для
  каждого прерывания. На процессорах Cortex-M в этом участвует область
  памяти, которая называется таблицей векторов. Обычно она расположена в
  самом начале флеш-памяти с нашим кодом (эта память перепрограммируется
  при каждой загрузке нового кода) и содержит список адресов ---
  расположений в памяти каждой функции прерывания. Конкретная раскладка
  начала памяти определена Arm в
  #link(url_ddi0403)[Architecture Reference Manual];
  для наших целей важно, что байты с 64 по 256 содержат адреса всех 48
  обработчиков прерываний для используемого нами процессора nRF, по четыре
  байта на адрес. У каждого прерывания есть номер от 0 до 47. Например,
  `TIMER0` --- прерывание номер 8, поэтому байты с 96 по 100 содержат
  четырёхбайтовый адрес его обработчика. Когда NVIC велит процессору
  обработать прерывание номер 8, процессор читает адрес, сохранённый в
  этих байтах, и переходит к нему.
])

#let ln_rt = link("https://docs.rs/cortex-m-rt")[`cortex-m-rt`]
#tr(
en: [
  How is this vector table generated in our code? We use the #ln_rt crate which handles
  this for us. It provides a default interrupt for every unused position
  (since every position must be filled) and allows our code to override
  this default whenever we want to specify our own interrupt handler. We
  do this using the `#[interrupt]` macro, which requires that our function
  be given a specific name related to the interrupt it handles. Then the
  `cortex-m-rt` crate uses its linker script to arrange for the address of
  that function to be placed in the right part of memory.
],
ru: [
  Как эта таблица векторов генерируется в нашем коде? За это отвечает
  крейт #ln_rt, который
  делает всё необходимое. Он задаёт прерывание по умолчанию для каждой
  неиспользуемой позиции (поскольку каждая позиция должна быть заполнена)
  и позволяет нашему коду переопределить это значение, когда нам нужно
  указать собственный обработчик прерывания. Для этого мы используем
  макрос `#[interrupt]`, который требует, чтобы функция имела определённое
  имя, связанное с обрабатываемым прерыванием. Затем крейт `cortex-m-rt`
  использует свой скрипт компоновщика, чтобы адрес этой функции оказался в
  нужной части памяти.
])

#let url_book = "https://docs.rust-embedded.org/book/"
#tr(
en: [
  For more details on how these interrupt handlers are managed in Rust,
  see the Exceptions and Interrupts chapters in the
  #link(url_book)[Embedded Rust Book].
],
ru: [
  Подробнее о том, как в Rust управляются эти обработчики прерываний, см.
  главы об исключениях и прерываниях во
  #link(url_book)[встраиваемой книге Rust].
])
