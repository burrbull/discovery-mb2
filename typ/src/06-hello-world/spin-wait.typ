#import "../../config.typ": *

#h1((
  en: [Spin wait],
  ru: [Активное ожидание],
), offset: whole)

#tr(
en: [
  To blink the LED, we need to wait about a half-second between each
  change. How do we do that?
],
ru: [
  Чтобы светодиод мигал, между переключениями нужна пауза примерно в
  полсекунды. Как её сделать?
])

#tr(
en: [
  Well, here's the dumb way. It's not good, but it's a start. Take a look
  at `examples/spin-wait.rs`.
],
ru: [
  Что ж, вот самый простой, «глупый» способ. Он плохой, но с него можно
  начать. Посмотрите `examples/spin-wait.rs`.
])

#insert-code(read("examples/spin-wait.rs"))

#tr(
en: [
  Run this with `cargo run --release --example spin-wait` --- the
  `--release` is really important here --- and you should see the LED on
  your MB2 flash on and off _about_ once per second.
],
ru: [
  Запустите её командой `cargo run --release --example spin-wait` --- флаг
  `--release` здесь очень важен --- и вы увидите, что светодиод на MB2
  мигает _примерно_ раз в секунду.
])

#tr(
en: [
  Things you might be wondering:
],
ru: [
  Возможно, у вас возникнут вопросы:
])
- #tr(
  en: [
    *What are those `_` characters in that number?* Rust allows
    these in numbers and ignores them. It's really convenient to make big
    numbers more readable. Here we are using them as commas (or whatever
    the separator is for groups of three digits in your country).
  ],
  ru: [
    *Что за символы `_` в числе?* Rust разрешает их в числах и
    просто игнорирует. Это удобно, чтобы сделать большие числа читаемее.
    Здесь они выполняют роль разделителей разрядов (запятых или того, что
    принято в вашей стране для групп из трёх цифр).
  ])
- #tr(
  en: [
    *If the nRF52833 is running at 64MHz, why is the wait loop
    iterating only 4M times? Shouldn't it be 32M?* The wait loop executes
    several instructions each time through: the `nop` (see next section),
    some bookkeeping, and a branch back to the start of the loop. The code
    generated is roughly this for the first `wait()` call
  ],
  ru: [
    *Если nRF52833 работает на 64 МГц, почему цикл ожидания
    выполняется всего 4 млн раз? Разве не должно быть 32 млн?* На каждом
    проходе цикл выполняет несколько инструкций: `nop` (см. следующий
    раздел), служебные операции и переход назад к началу цикла. Для
    первого вызова `wait()` сгенерированный код примерно такой:
  ])

  ```asm
  .LBB1_4:
      adds r3, #1
      nop
      cmp  r3, r2
      bne  .LBB1_4
  ```

  #tr(
  en: [
    and this for the second
  ],
  ru: [
    а для второго:
  ])

  ```asm
  .LBB1_6:
      subs  r3, #1
      nop
      bne   .LBB1_6
  ```

  #tr(
  en: [
    This is only three or four instructions, but the backward branch may
    cost an extra bit. Notice that these _are not the same_: the
    compiler chooses to emit different instructions for the first and
    second wait loops. See "it varies depending" below.
  ],
  ru: [
    Это всего три-четыре инструкции, но обратный переход может стоить ещё
    немного времени. Обратите внимание, что они _не одинаковы_:
    компилятор выбрал разные инструкции для первого и второго циклов
    ожидания. См. «зависит от обстоятельств» ниже.
  ])

  #tr(
  en: [
    Still, we're executing about 4 instructions per loop iteration. This
    means that on our 64MHz CPU a half-second spin should take 64M/2/4 =
    8M iterations to complete. So something is slowing us down by a factor
    of 2. What? I dunno. This whole thing is terrible.
  ],
  ru: [
    Тем не менее на каждой итерации выполняется около 4 инструкций.
    Значит, на нашем процессоре с частотой 64 МГц полусекундное ожидание
    должно занимать 64M/2/4 = 8 млн итераций. Получается, что что-то
    замедляет нас вдвое. Что именно? Честно говоря, не знаю. Всё это
    ужасно.
  ])
- #tr(
  en: [
    *Why is `--release` so all-important?* Try without it. Notice
    that the LED is still flashing on and off, but with a period of
    _many_ seconds. The wait loop is now unoptimized and is taking
    many instructions each time through.
  ],
  ru: [
    *Почему `--release` так важен?* Попробуйте запустить без него.
    Светодиод всё так же будет мигать, но период будет составлять
    _много_ секунд. Цикл ожидания теперь не оптимизирован и на каждом
    проходе выполняет много инструкций.
  ])
- #tr(
  en: [
    *What is that `nop()` call and why is it there?* We shall
    answer this in the next section.
  ],
  ru: [
    *Что за вызов `nop()` и зачем он нужен?* Ответим на этот вопрос
    в следующем разделе.
  ])
- #tr(
  en: [
    *Why do you refer to this as "the dumb way"?*
    - *It isn't precise*. Trying to tune that loop to reliably hit
      exactly 0.5 seconds is… not really a thing.
    - *It varies depending*. Different CPU? Different compilation
      flags? Different anything really? Now the timing has changed.
    - *It sucks power*. The CPU is running instructions as fast as
      it can, just to stay in place. If there's nothing else for it to do,
      it should quietly sleep until it is needed again. This doesn't
      matter much if you have USB power. But if you hook up your MB2 using
      the battery pack you'll really feel this.
  ],
  ru: [
    *Почему вы называете это «глупым способом»?*
    - *Он неточный*. Подогнать цикл так, чтобы он надёжно
      укладывался ровно в 0,5 секунды, --- не реальная задача.
    - *Он зависит от обстоятельств*. Другой процессор? Другие флаги
      компиляции? Да что угодно? И время уже другое.
    - *Он расходует энергию*. Процессор выполняет инструкции на
      полной скорости просто ради того, чтобы «стоять на месте». Если
      делать больше нечего, ему лучше тихо уснуть до тех пор, пока он
      снова не понадобится. При питании от USB это не так важно. Но если
      подключить MB2 к аккумуляторному блоку, вы это почувствуете.
  ])

#tr(
en: [
  In the next section, we'll discuss `nop()`. After that, we'll talk more
  about the other things about our blinky that need improving.
],
ru: [
  В следующем разделе мы разберём `nop()`. После этого поговорим и о
  других недостатках нашей мигалки, которые нужно исправить.
])

#tr(
en: [
  For such a simple program, this is a pretty complicated program. That's
  why we start with blinky.
],
ru: [
  Для такой простой программы она довольно сложна. Поэтому мы и начинаем с
  мигалки.
])
