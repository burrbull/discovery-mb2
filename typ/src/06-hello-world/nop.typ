#import "../../config.typ": *

#h1([NOP], offset: whole)

#tr(
en: [
  You might wonder what that `nop()` call is doing in the `wait()` loop in
  `src/bin/spin-wait.rs`.
],
ru: [
  Возможно, вам интересно, что делает вызов `nop()` в цикле `wait()` в
  `src/bin/spin-wait.rs`.
])

#tr(
en: [
  The answer is that it literally does nothing. The `nop()` function
  causes the compiler to put a `NOP` Arm machine instruction at that point
  in the program. `NOP` is a special instruction that causes the CPU to
  skip it. To ignore it. To literally do No OPeration with it (hence the
  name).
],
ru: [
  Ответ: он буквально ничего не делает. Функция `nop()` заставляет
  компилятор поместить в это место программы машинную инструкцию Arm
  `NOP`. `NOP` --- особая инструкция, из-за которой процессор её
  пропускает. Игнорирует. Буквально выполняет No OPeration,
  «операцию-ничего» (отсюда и название).
])

#tr(
en: [
  So get rid of that line and recompile the program. Don't forget
  `--release` mode. Then run it.
],
ru: [
  Итак, уберите эту строку, пересоберите программу --- не забудьте режим
  `--release` --- и запустите её.
])

#tr(
en: [
  We're back to a slightly darker solid LED again. With no loop body, the
  compiler's optimizer decided that `wait()` function wasn't doing
  anything. So it just removed it for you at compile time. Thanks
  optimizer. You have made my wait loop infinitely fast.
],
ru: [
  Светодиод снова горит ровным светом, только немного тусклее. Без тела
  цикла оптимизатор компилятора решил, что функция `wait()` ничего не
  делает, и просто убрал её на этапе сборки. Спасибо, оптимизатор. Ты
  сделал мой цикл ожидания бесконечно быстрым.
])

#tr(
en: [
  How does `nop()` do its job? Well, if you look at the implementation of
  `nop()` you will find (after a bunch of digging around) that it is
  implemented like this:
],
ru: [
  Как же `nop()` выполняет свою работу? Если заглянуть в реализацию
  `nop()` (после некоторых поисков), окажется, что она устроена так:
])

```rust
asm!("nop", options(nomem, nostack, preserves_flags));
```

#tr(
en: [
  The `nop()` function is "inlined", so when you "call" it an actual Arm
  `NOP` assembly instruction is inserted into your program's code at that
  point. Because details, this `NOP` will not be removed or moved around
  by the compiler: it will stay right there where you put it.
],
ru: [
  Функция `nop()` «встраивается» (inlined), поэтому при вызове в код
  программы в этом месте вставляется настоящая ассемблерная инструкция Arm
  `NOP`. Поскольку это ассемблерная вставка, компилятор не удалит и не
  переместит эту инструкцию: она останется там, где вы её поставили.
])

#tr(
en: [
  The ability to insert assembly code into your program where needed is
  sometimes quite important in embedded programming. Sometime a CPU will
  have instructions the compiler doesn't know about, but that you still
  need in order to use the CPU effectively. Rust's `asm!()` directive
  gives you a way to do that.
],
ru: [
  Возможность вставлять ассемблерный код в программу там, где это нужно,
  во встраиваемом программировании иногда очень важна. Бывает, что у
  процессора есть инструкции, о которых компилятор не знает, но без
  которых нельзя эффективно использовать процессор. Директива `asm!()` в
  Rust даёт возможность это сделать.
])

#tr(
en: [
  Our spin-wait is still terrible. Let's talk about doing better.
],
ru: [
  Наш цикл ожидания по-прежнему никуда не годится. Поговорим о том, как
  сделать лучше.
])
