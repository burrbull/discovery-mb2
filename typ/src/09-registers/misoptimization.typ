#import "../../config.typ": *

#h1((
  en: [(mis)Optimization],
  ru: [Ошибочная оптимизация],
), offset: whole)

#tr(
en: [
  Reads/writes to registers are quite special. I may even dare to say that
  they are embodiment of side effects. In the previous example we wrote
  four different values to the same register. If you didn't know that
  address was a register, you may have simplified the logic to just write
  the final value `0x00000000` into the register.
],
ru: [
  Чтения и записи в регистры --- особенная вещь. Осмелюсь даже сказать,
  что они воплощают побочные эффекты. В предыдущем примере мы четыре раза
  записали разные значения в один и тот же регистр. Если бы вы не знали,
  что этот адрес --- регистр, вы могли бы упростить логику и просто
  записать в регистр итоговое значение `0x00000000`.
])

#tr(
en: [
  Actually, LLVM, the compiler's backend / optimizer, does not know we are
  dealing with a register and will merge the writes thus changing the
  behavior of our program. Let's check that really quick.
],
ru: [
  На самом деле LLVM, бэкенд и оптимизатор компилятора, не знает, что мы
  работаем с регистром, и объединит записи, изменив поведение программы.
  Быстро проверим это.
])

#tr(
en: [
  First, we'll use cargo objdump to get us the assembly of the build
  artifacts from both the optimized and the non-optimized build.
],
ru: [
  Сначала с помощью cargo objdump получим ассемблерный код собранных
  артефактов, и оптимизированной, и неоптимизированной сборки.
])

#raw(block: true,
"# " + ts(
  en: "Non-optimized",
  ru: "Без оптимизации",
) + "
cargo objdump -- --disassemble --no-show-raw-insn --source > debug.dump
# " + ts(
  en: "Optimized",
  ru: "С оптимизацией",
) + "
cargo objdump --release -- --disassemble --no-show-raw-insn --source > release.dump
")

#tr(
en: [
  Let's see what's in there. Specifically, let's try to find the assembly
  that manipulates the `OUT` register.
],
ru: [
  Посмотрим, что внутри. В частности, найдём ассемблерный код, который
  манипулирует регистром `OUT`.
])

#tr(
en: [
  First, let's have a look at the contents of `debug.dump`, the assembly
  from the non-optimized build. I skipped a bunch and added my comments
  behind the `; <--`, indicating the line number in the source code that
  corresponds to the instruction.
],
ru: [
  Сначала посмотрим содержимое `debug.dump`, то есть ассемблер из
  неоптимизированной сборки. Я пропустил часть и добавил свои комментарии
  после `; <--`: они указывают номер строки исходного кода, которой
  соответствует инструкция.
])

#raw(block: true,
"$ cat debug.dump
[...]
00000158 <main>:
     158:       push    {r7, lr}
     15a:       mov r7, sp
     15c:       bl  0x160 <registers::__cortex_m_rt_main::h0b7888ca966441cf> @ imm = #0x0

00000160 <registers::__cortex_m_rt_main::h0b7888ca966441cf>:
     160:       push    {r7, lr}
     162:       mov r7, sp
     164:       sub sp, #0x8
     166:       bl  0x198 <registers::init::hb6346637538e8ec5> @ imm = #0x2e
     16a:       movw    r1, #0x504        ; <-- " + ts(
                                                  en: "Load lower half of `OUT` register address into register `r1`",
                                                  ru: "Загружаем младшую половину адреса регистра `OUT` в регистр `r1`",
                                                ) + "
     16e:       movt    r1, #0x5000       ; <-- " + ts(
                                                  en: "Load upper half of `OUT` register address into register `r1`",
                                                  ru: "Загружаем старшую половину адреса регистра `OUT` в регистр `r1`",
                                                ) + "
     172:       str r1, [sp, #0x4]
     174:       ldr r0, [r1]          ; <-- (16) " + ts(
                                                  en: "Load value at the address in `r1` into `r0`.",
                                                  ru: "Загружаем значение по адресу из `r1` в `r0`.",
                                                ) + "
     176:       orr r0, r0, #0x200000 ; <-- (16) " + ts(
                                                  en: "Bitwise OR the value in `r0` with `0x200000`, and store in `r0`",
                                                  ru: "Побитовое ИЛИ значения `r0` с `0x200000`, результат сохраняем в `r0`",
                                                ) + "
     17a:       str r0, [r1]          ; <-- (16) " + ts(
                                                  en: "Store contents of `r0` in memory at address from `r1`",
                                                  ru: "Записываем содержимое `r0` в память по адресу из `r1`",
                                                ) + "
     17c:       ldr r0, [r1]          ; <-- (19) " + ts(
                                                  en: "Load value at the address in `r1` into `r0`.",
                                                  ru: "Загружаем значение по адресу из `r1` в `r0`.",
                                                ) + "
     17e:       orr r0, r0, #0x80000  ; <-- (19) " + ts(
                                                  en: "Bitwise OR the value in `r0` with `0x80000`, and store in `r0`",
                                                  ru: "Побитовое ИЛИ значения `r0` с `0x80000`, результат сохраняем в `r0`",
                                                ) + "
     182:       str r0, [r1]          ; <-- (19) " + ts(
                                                  en: "Store contents of `r0` in memory at address from `r1`",
                                                  ru: "Записываем содержимое `r0` в память по адресу из `r1`",
                                                ) + "
     184:       ldr r0, [r1]          ; <-- (22) " + ts(
                                                  en: "Load value at the address in `r1` into `r0`.",
                                                  ru: "Загружаем значение по адресу из `r1` в `r0`.",
                                                ) + "
     186:       bic r0, r0, #0x200000 ; <-- (22) " + ts(
                                                  en: "Bitwise AND the value in `r0` with bitwise complement of `0x200000`, and store in `r0`",
                                                  ru: "Побитовое И значения `r0` с побитовой инверсией `0x200000`, результат сохраняем в `r0`",
                                                ) + "
     18a:       str r0, [r1]          ; <-- (22) " + ts(
                                                  en: "Store contents of `r0` in memory at address from `r1`",
                                                  ru: "Записываем содержимое `r0` в память по адресу из `r1`",
                                                ) + "
     18c:       ldr r0, [r1]          ; <-- (25) " + ts(
                                                  en: "Load value at the address in `r1` into `r0`.",
                                                  ru: "Загружаем значение по адресу из `r1` в `r0`.",
                                                ) + "
     18e:       bic r0, r0, #0x80000  ; <-- (25) " + ts(
                                                  en: "Bitwise AND the value in `r0` with bitwise complement of `0x80000`, and store in `r0`",
                                                  ru: "Побитовое И значения `r0` с побитовой инверсией `0x80000`, результат сохраняем в `r0`",
                                                ) + "
     192:       str r0, [r1]          ; <-- (25) " + ts(
                                                  en: "Store contents of `r0` in memory at address from `r1`",
                                                  ru: "Записываем содержимое `r0` в память по адресу из `r1`",
                                                ) + "
     194:       b   0x196 <registers::__cortex_m_rt_main::h0b7888ca966441cf+0x36> @ imm = #-0x2
     196:       b   0x196 <registers::__cortex_m_rt_main::h0b7888ca966441cf+0x36> @ imm = #-0x4
[...]
")

#tr(
en: [
  As you can see, the non-optimized assembly contains 4 loads, 4 stores,
  and 4 bit manipulation instructions. Those correspond nicely with the
  code we wrote. Now, let's have a look at the optimized assembly.
],
ru: [
  Как видите, неоптимизированный ассемблер содержит 4 загрузки, 4 записи и
  4 битовые операции. Они хорошо соответствуют написанному нами коду.
  Теперь посмотрим на оптимизированный ассемблер.
])

#raw(block: true,
"$ cat release.dump
[...]
00000158 <main>:
     158:       push    {r7, lr}
     15a:       mov r7, sp
     15c:       bl  0x160 <registers::__cortex_m_rt_main::h1f38525e07b97485> @ imm = #0x0

00000160 <registers::__cortex_m_rt_main::h1f38525e07b97485>:
     160:       push    {r7, lr}
     162:       mov r7, sp
     164:       bl  0x17a <registers::init::h4390f1d4f8a071f7> @ imm = #0x12
     168:       movw    r0, #0x504          ; <-- " + ts(
                                                  en: "Load lower half of `OUT` register address into register `r0`",
                                                  ru: "Загружаем младшую половину адреса регистра `OUT` в регистр `r0`",
                                                ) + "
     16c:       movt    r0, #0x5000         ; <-- " + ts(
                                                  en: "Load upper half of `OUT` register address into register `r0`",
                                                  ru: "Загружаем старшую половину адреса регистра `OUT` в регистр `r0`",
                                                ) + "
     170:       ldr r1, [r0]                ; <-- " + ts(
                                                  en: "(?) Load value at the address in `r0` into `r1`.",
                                                  ru: "(?) Загружаем значение по адресу из `r0` в `r1`.",
                                                ) + "
     172:       bic r1, r1, #0x280000       ; <-- " + ts(
                                                  en: "(?) Bitwise AND the value in `r1` with bitwise complement of `0x280000`, and store in `r1`",
                                                  ru: "(?) Побитовое И значения `r1` с побитовой инверсией `0x280000`, результат сохраняем в `r1`",
                                                ) + "
     176:       str r1, [r0]                ; <-- " + ts(
                                                  en: "(?) Store contents of `r0` in memory at address from `r0`",
                                                  ru: "(?) Записываем содержимое `r1` в память по адресу из `r0`",
                                                ) + "
     178:       b   0x178 <registers::__cortex_m_rt_main::h1f38525e07b97485+0x18> @ imm = #-0x4
[...]
")

#tr(
en: [
  Huh? Just a single load - bit manipulate - store? The state of the LEDs
  didn't change this time! The `str` instruction is the one that writes a
  value to the register. Our _debug_ (unoptimized) program had four
  of them, one for each write to the register, but the _release_
  (optimized) program only has one.
],
ru: [
  Хм, всего одна загрузка, одна битовая операция и одна запись? Состояние
  светодиодов в этот раз не изменилось! Инструкция `str` --- та, что
  записывает значение в регистр. В _отладочной_ (неоптимизированной)
  программе их было четыре, по одной на каждую запись в регистр, а в
  _release_ (оптимизированной) программе только одна.
])

#tr(
en: [
  How do we prevent LLVM from misoptimizing our program? We use
  _volatile_ operations instead of plain reads/writes
  (`examples/volatile.rs`):
],
ru: [
  Как не дать LLVM ошибочно оптимизировать программу? Вместо обычных
  чтений и записей используем _volatile_-операции
  (`examples/volatile.rs`):
])

#insert-code(read("examples/volatile.rs"))

#tr(
en: [
  Let's run cargo objdump once again, with optimizations enabled.
],
ru: [
  Запустим cargo objdump ещё раз, с включёнными оптимизациями.
])

```
cargo objdump -q --release --example volatile -- --disassemble --no-show-raw-insn  > release.volatile.dump
```

#tr(
en: [
  All right, now have a look at what's inside:
],
ru: [
  Хорошо, теперь посмотрим, что внутри:
])

```
$ cat release.volatile.dump
[...]
00000158 <main>:
     158:       push    {r7, lr}
     15a:       mov r7, sp
     15c:       bl  0x160 <registers::__cortex_m_rt_main::h1f38525e07b97485> @ imm = #0x0

00000160 <registers::__cortex_m_rt_main::h1f38525e07b97485>:
     160:       push    {r7, lr}
     162:       mov r7, sp
     164:       bl  0x192 <registers::init::h4390f1d4f8a071f7> @ imm = #0x2a
     168:       movw    r0, #0x504
     16c:       movt    r0, #0x5000
     170:       ldr r1, [r0]
     172:       orr r1, r1, #0x200000
     176:       str r1, [r0]
     178:       ldr r1, [r0]
     17a:       orr r1, r1, #0x80000
     17e:       str r1, [r0]
     180:       ldr r1, [r0]
     182:       bic r1, r1, #0x200000
     186:       str r1, [r0]
     188:       ldr r1, [r0]
     18a:       bic r1, r1, #0x80000
     18e:       str r1, [r0]
     190:       b   0x190 <registers::__cortex_m_rt_main::h1f38525e07b97485+0x30> @ imm = #-0x4
[...]
```

#tr(
en: [
  Hey, look at that! Now we've got our four load - manipulate - store
  cycles back. Step through the code once again using GDB to see the
  volatile operations in action!
],
ru: [
  Смотрите-ка! Теперь у нас снова четыре цикла «загрузка --- изменение ---
  запись». Пройдите код ещё раз в GDB, чтобы увидеть volatile-операции в
  действии!
])
