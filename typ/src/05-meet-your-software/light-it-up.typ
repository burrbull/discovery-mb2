#import "../../config.typ": *

#h1((
  en: [Light it up],
  ru: [Зажигаем светодиод],
), offset: whole)

#let ln_outputpin = link("https://docs.rs/embedded-hal/0.2.6/embedded_hal/digital/v2/trait.OutputPin.html")[`OutputPin`]
#tr(
en: [
  We will finish this chapter by making one of the many LEDs on the MB2
  light up. In order to get this task done we will use one of the traits
  provided by `embedded-hal`, specifically the
  #ln_outputpin trait which allows us to turn a pin on or off.
],
ru: [
  Закончим главу тем, что зажжём один из многочисленных светодиодов MB2.
  Для этого воспользуемся одним из трейтов, которые предоставляет
  `embedded-hal`, а именно трейтом #ln_outputpin,
  который позволяет включать и выключать вывод.
])

= #tr(
  en: [The micro:bit LEDs],
  ru: [Светодиоды micro:bit],
)

#tr(
en: [
  On the back of the micro:bit you can see a 5x5 square of LEDs, usually
  called an LED matrix. This matrix alignment is used so that instead of
  having to use 25 separate pins to drive every single one of the LEDs, we
  can just use 10 (5+5) pins in order to control which column and which
  row of our matrix lights up.
],
ru: [
  На обратной стороне micro:bit видно квадрат 5×5 из светодиодов, который
  обычно называют матрицей светодиодов (LED matrix). Такое расположение
  позволяет обойтись не 25 отдельными выводами для управления каждым
  светодиодом, а всего 10 (5+5): ими задаётся, какой столбец и какая
  строка матрицы будут гореть.
])

#tr(
en: [
  Right now we will use the `microbit-v2` crate to manipulate the LEDs. In
  the #link(<hello-world>)[next chapter] we will go in
  detail through all of the options available.
],
ru: [
  Пока для управления светодиодами мы будем использовать крейт
  `microbit-v2`. В #link(<hello-world>)[следующей главе]
  подробно разберём все доступные варианты.
])

= #tr(
  en: [Actually lighting it up!],
  ru: [Зажигаем светодиод!],
)

#tr(
en: [
  The code required to light up an LED in the matrix is actually quite
  simple but it requires a bit of setup. First take a look at
  `src/main.rs`; then we can go through it step by step.
],
ru: [
  Код, который зажигает светодиод в матрице, на самом деле довольно прост,
  но требует небольшой подготовки. Сначала посмотрите на `src/main.rs`, а
  затем пройдёмся по нему шаг за шагом.
])

#insert-code(read("src/main.rs"))

#tr(
en: [
  The first few lines until the `main` function just do some basic imports
  and setup we mostly looked at before. However, the `main` function looks
  pretty different to what we have seen up to now.
],
ru: [
  Первые строки до функции `main` --- это базовые импорты и настройка, с
  которыми мы в основном уже встречались. А вот функция `main` выглядит
  совсем иначе, чем всё, что мы видели до сих пор.
])

#tr(
en: [
  The first line is related to how most HALs written in Rust work
  internally. As discussed before they are built on top of PAC crates
  which own (in the Rust sense) all the peripherals of a chip. When we say
],
ru: [
  Первая строка связана с внутренним устройством большинства HAL,
  написанных на Rust. Как мы обсуждали ранее, они строятся поверх крейтов
  PAC, которые владеют (в смысле Rust) всей периферией чипа. Когда мы
  пишем
])

```
let mut board = Board::take().unwrap();
```

#tr(
en: [
  We take all of these peripherals from the PAC and bind them to a
  variable. In this specific case we are not only working with a HAL but
  with an entire BSP, so this also takes ownership of the Rust
  representation of the other chips on the board.
],
ru: [
  мы забираем всю эту периферию у PAC и связываем её с переменной. В этом
  случае мы работаем не просто с HAL, а со всем BSP, поэтому вызов также
  забирает во владение Rust-представление других чипов на плате.
])

#quote(block: true)[
#tr(
en: [
  *NOTE*: If you are wondering why we have to call `unwrap()` here,
  in theory it is possible for `take()` to be called more than once. This
  would lead to the peripherals being represented by two separate
  variables and thus lots of possible confusing behaviour because two
  variables modify the same resource. In order to avoid this, PACs are
  implemented in a way that it would panic if you tried to take the
  peripherals twice.
],
ru: [
  *ПРИМЕЧАНИЕ*: Если вам интересно, зачем здесь `unwrap()`: в
  теории `take()` может быть вызван более одного раза. Тогда периферия
  будет представлена двумя разными переменными, и две переменные будут
  менять один и тот же ресурс, что приведёт к путанице в поведении. Чтобы
  этого избежать, PAC реализованы так, что при повторном взятии периферии
  программа запаникует.
])
]

#tr(
en: [
  (Again, if you are confused by all of this, the
  #link(<hello-world>)[next chapter] will go through it
  all again in greater detail.)
],
ru: [
  (Если всё это вас запутало, в #link(<hello-world>)[следующей главе]
  всё объясняется ещё раз, подробнее.)
])

#tr(
en: [
  Now we can light the LED connected to `row1`, `col1` up by setting the
  `row1` pin to high (i.e.~switching it on). The reason we can leave
  `col1` set to low is because of how the LED matrix circuit works.
  Furthermore, `embedded-hal` is designed in a way that every operation on
  hardware can possibly return an error, even just toggling a pin on or
  off. Since that is highly unlikely in our case, we can just `unwrap()`
  the result.
],
ru: [
  Теперь мы можем зажечь светодиод, подключённый к `row1`, `col1`,
  установив вывод `row1` в высокий уровень (то есть включив его). Вывод
  `col1` можно оставить в низком уровне, потому что так устроена схема
  матрицы светодиодов. Кроме того, `embedded-hal` спроектирован так, что
  любая операция с аппаратурой может вернуть ошибку, даже простое
  включение или выключение вывода. Поскольку в нашем случае это крайне
  маловероятно, можно просто вызвать `unwrap()` для результата.
])

= #tr(
  en: [Testing it],
  ru: [Проверка],
)

#tr(
en: [
  Testing our little program is quite simple. We run `cargo embed` and let
  it flash just like before. Then open our GDB and connect to the GDB
  stub.
],
ru: [
  Проверить нашу маленькую программу несложно. Запускаем `cargo embed` и
  даём ему прошить программу, как и раньше. Затем открываем GDB и
  подключаемся к GDB-стабу.
])

```
$ gdb ../../../target/thumbv7em-none-eabihf/debug/meet-your-software
(gdb) target remote :1337
Remote debugging using :1337
cortex_m_rt::Reset () at /home/nix/.cargo/registry/src/github.com-1ecc6299db9ec823/cortex-m-rt-0.6.12/src/lib.rs:489
489     pub unsafe extern "C" fn Reset() -> ! {
(gdb)
```

#tr(
en: [
  We now let the program run via the GDB `continue` command: one of the
  LEDs on the front of the micro:bit should light up.
],
ru: [
  Теперь запускаем программу командой GDB `continue`: один из светодиодов
  на передней стороне micro:bit должен загореться.
])
