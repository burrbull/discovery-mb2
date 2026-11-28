#import "../../config.typ": *

#h1((
  en: [Debug it],
  ru: [Отладка],
), offset: whole)

#tr(
en: [
  Let's figure out how to debug our little program. It doesn't really have
  any interesting bugs yet, but that's the best kind of program to learn
  debugging on.
],
ru: [
  Разберёмся, как отлаживать нашу маленькую программу. В ней пока нет
  по-настоящему интересных ошибок, но для обучения отладке такая программа
  --- лучший вариант.
])

= #tr(
  en: [How does this even work?],
  ru: [Как это вообще работает?],
)

#tr(
en: [
  Before we debug our program let's take a moment to quickly understand
  what is actually happening here. In the previous chapter we already
  discussed the purpose of the second chip on the board, as well as how it
  talks to our computer, but how can we actually use it?
],
ru: [
  Прежде чем отлаживать программу, уделим минуту тому, чтобы понять, что
  здесь происходит. В предыдущей главе мы уже обсуждали назначение второго
  чипа на плате и то, как он общается с нашим компьютером, но как именно
  мы можем им воспользоваться?
])

#tr(
en: [
  The little option `default.gdb.enabled = true` in `Embed.toml` made
  `cargo embed` open a so-called "GDB stub" after flashing. This is a
  server that our GDB can connect to and send commands like "set a
  breakpoint at address X". The server can then decide on its own how to
  handle this command. In the case of the `cargo embed` GDB stub it will
  forward the command via USB to the "debugging probe" on the second chip.
  This chip does the job of talking to the MCU for us.
],
ru: [
  Небольшая опция `default.gdb.enabled = true` в `Embed.toml` заставила
  `cargo embed` после прошивки открыть так называемый «GDB-стаб». Это
  сервер, к которому может подключиться наш GDB и отправлять ему команды
  вроде «поставь точку останова по адресу X». Сервер сам решает, как
  обработать команду. В случае GDB-стаба `cargo embed` передаёт команду по
  USB «отладочному зонду» на втором чипе. Именно этот чип общается с MCU
  вместо нас.
])

= #tr(
  en: [Let's debug!],
  ru: [Начинаем отладку!],
)

#tr(
en: [
  `cargo-embed` is running in our current shell. We can open a new shell
  and go back into our project directory. Once we are there we first have
  to open the binary in gdb like this:
],
ru: [
  `cargo-embed` работает в вашей текущей оболочке. Откройте новую оболочку
  и вернитесь в каталог проекта. Оказавшись там, сначала откройте бинарник
  в gdb:
])

```shell
$ gdb ../../../target/thumbv7em-none-eabihf/debug/examples/init
```

#quote(block: true)[
#tr(
en: [
  *NOTE* Depending on which GDB you installed you will have to use
  a different command to launch it.
  Check out #link(<setup-tools>)[chapter 3] if you forgot which one it was.
],
ru: [
  *ПРИМЕЧАНИЕ* В зависимости от того, какой GDB вы установили, для
  запуска может понадобиться другая команда. Если забыли, какая именно,
  посмотрите #link(<setup-tools>)[главу 3].
])
]

#let url_new_workspace = "https://doc.rust-lang.org/book/ch14-03-cargo-workspaces.html#creating-a-workspace"
#tr(
en: [
  The `../../..` in this command is needed, since each example project is
  in a "workspace" that contains the entire book. Workspaces have a single
  shared `target` directory.
  Check out #link(url_new_workspace)[Workspaces chapter in Rust Book]
  for more.
],
ru: [
  Часть `../../..` в этой команде нужна, потому что каждый пример-проект
  входит в рабочее пространство (workspace), которое включает всю книгу. У
  него единый общий каталог `target`. Подробнее см.
  #link(url_new_workspace)[в главе о рабочих пространствах книги по Rust].
])

#quote(block: true)[
#tr(
en: [
  *NOTE* If `cargo-embed` prints a lot of warnings here don't worry
  about it. As of now it does not fully implement the GDB protocol, and
  thus might not recognize all the commands your GDB is sending to it. As
  long as GDB does not crash, you are fine.
],
ru: [
  *ПРИМЕЧАНИЕ* Если `cargo-embed` выводит здесь много
  предупреждений, не беспокойтесь. На данный момент он не полностью
  реализует протокол GDB, поэтому может не распознать некоторые команды,
  которые ему отправляет GDB. Пока GDB не падает, всё в порядке.
])
]

#tr(
en: [
  Next we will have to connect to the GDB stub. It runs on
  `localhost:1337` by default so in order to connect to it run the
  following:
],
ru: [
  Теперь нужно подключиться к GDB-стабу. По умолчанию он работает на
  `localhost:1337`, поэтому для подключения выполните:
])

```shell
(gdb) target remote :1337
Remote debugging using :1337
0x00000116 in nrf52833_pac::{{impl}}::fmt (self=0xd472e165, f=0x3c195ff7) at /home/nix/.cargo/registry/src/github.com-1ecc6299db9ec823/nrf52833-pac-0.9.0/src/lib.rs:157
157     #[derive(Copy, Clone, Debug)]
```

#quote(block: true)[
#tr(
en: [
  *NOTE* The example in the repository for this chapter may change
  over time. Line numbers and other source details may thus be different
  from what is shown here and below.
],
ru: [
  *ПРИМЕЧАНИЕ* Пример в репозитории для этой главы может со
  временем меняться. Поэтому номера строк и другие детали исходного кода
  могут отличаться от показанных здесь и ниже.
])

#let url_issue3438 = "https://github.com/probe-rs/probe-rs/issues/3438"
#let url_issue27 = "https://github.com/rust-embedded/discovery-mb2/issues/27"
#tr(
en: [
  If the program fails to halt after starting, and you end up somewhere
  deeper in the program like the following, then try running
  `monitor reset halt` to reset. This is due to
  #link(url_issue3438)[a bug] in `probe-rs`,
  see #link(url_issue27)[issue \#27] for more details.
],
ru: [
  Если программа не останавливается после запуска и вы оказываетесь где-то
  глубже в программе, как показано ниже, попробуйте выполнить
  `monitor reset halt`, чтобы сбросить её.
  Это связано с #link(url_issue3438)[ошибкой] в `probe-rs`\;
  подробности см. в #link(url_issue27)[issue \#27].
])

```shell
(gdb) target remote :1337
Remote debugging using :1337
init::__cortex_m_rt_main () at mdbook/src/05-meet-your-software/examples/init.rs:19
19              asm::nop();
(gdb) monitor reset halt
Resetting and halting target
Target halted
```
]

#tr(
en: [
  Next what we want to do is get to the `main` function of our program. We
  will do this by first setting a breakpoint there and then continuing
  program execution until we hit the breakpoint:
],
ru: [
  Далее нам нужно попасть в функцию `main` нашей программы. Для этого
  сначала поставим там точку останова, а затем продолжим выполнение
  программы, пока не дойдём до неё:
])

```
(gdb) break main
Breakpoint 1 at 0x104: file src/05-meet-your-software/examples/init.rs, line 9.
Note: automatically using hardware breakpoints for read-only addresses.
(gdb) continue
Continuing.

Breakpoint 1, init::__cortex_m_rt_main_trampoline () at src/05-meet-your-software/examples/init.rs:9
9       #[entry]
```

#tr(
en: [
  Breakpoints can be used to stop the normal flow of a program. The
  `continue` command will let the program run freely _until_ it
  reaches a breakpoint. In this case, until it reaches the `main` function
  because there's a breakpoint there.
],
ru: [
  Точки останова позволяют остановить обычный ход выполнения программы.
  Команда `continue` позволяет программе работать свободно, _пока_
  она не дойдёт до точки останова. В данном случае --- до функции `main`,
  потому что там стоит точка останова.
])

#tr(
en: [
  Note that GDB output says "Breakpoint 1". Remember that our processor
  can only use a limited amount of these breakpoints, so it's a good idea
  to pay attention to these messages. If you happen to run out of
  breakpoints, you can list all the current ones with `info break` and
  delete desired ones with `delete <breakpoint-num>`.
],
ru: [
  Обратите внимание, что GDB пишет «Breakpoint 1». Помните, что процессор
  может использовать ограниченное количество таких точек, поэтому полезно
  следить за этими сообщениями. Если точки закончатся, можно вывести все
  текущие командой `info break` и удалить ненужные командой
  `delete <breakpoint-num>`.
])

#tr(
en: [
  For a nicer debugging experience, we'll be using GDB's Text User
  Interface (TUI). To enter into that mode, on the GDB shell enter the
  following command:
],
ru: [
  Для более удобной отладки будем использовать текстовый пользовательский
  интерфейс GDB (TUI). Чтобы включить этот режим, введите в оболочке GDB
  следующую команду:
])

```
(gdb) layout src
```

#quote(block: true)[
#tr(
en: [
  *NOTE* Apologies Windows users. The GDB shipped with the GNU Arm
  Embedded Toolchain doesn't support this TUI mode `:-(`.
],
ru: [
  *ПРИМЕЧАНИЕ* Извиняемся перед пользователями Windows: GDB из
  набора GNU Arm Embedded Toolchain не поддерживает этот режим TUI `:-(`.
])
]

#let (src, alt) = (
  "../assets/gdb-layout-src.png",
  ts(
    en: "GDB session",
    ru: "Сеанс GDB",
  )
)
#if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
  )
} else {
  figure(
    image(src),
    caption: alt,
  )
}

#tr(
en: [
  GDB's break command does works for more than just function names: it can
  also break at certain line numbers. If we want to break in line 13 we
  can simply do:
],
ru: [
  Команда `break` в GDB работает не только с именами функций: можно
  ставить точку и на определённую строку. Чтобы остановиться на строке 13,
  достаточно написать:
])

```
(gdb) break 13
Breakpoint 2 at 0x110: file src/05-meet-your-software/examples/init.rs, line 13.
(gdb) continue
Continuing.

Breakpoint 2, init::__cortex_m_rt_main () at src/05-meet-your-software/examples/init.rs:13
(gdb)
```

#tr(
en: [
  At any point you can leave the TUI mode using the following command:
],
ru: [
  В любой момент можно выйти из режима TUI командой:
])

```
(gdb) tui disable
```

#tr(
en: [
  We are now "on" the `_y = x` statement; that statement hasn't been
  executed yet. This means that `x` is initialized but `_y` could contain
  anything. Let's inspect `x` using the `print` command:
],
ru: [
  Теперь мы «стоим» на инструкции `_y = x`; эта инструкция ещё не
  выполнена. Это значит, что `x` уже инициализирована, а `_y` может
  содержать что угодно. Посмотрим на `x` с помощью команды `print`:
])

```
(gdb) print x
$1 = 42
(gdb) print &x
$2 = (*mut i32) 0x20003fe8
(gdb)
```

#tr(
en: [
  As expected, `x` contains the value `42`. The command `print &x` prints
  the address of the variable `x`. The interesting bit here is that GDB
  output shows the type of the reference: `*mut i32`, a pointer to a
  mutable `i32` value.
],
ru: [
  Как и ожидалось, `x` содержит значение `42`. Команда `print &x` выводит
  адрес переменной `x`. Интересно здесь то, что вывод GDB показывает и тип
  ссылки: `*mut i32` --- указатель на изменяемое значение `i32`.
])

#tr(
en: [
  If we want to continue the program execution line by line, we can do
  that using the `next` command. Let's proceed to the `loop {}` statement:
],
ru: [
  Если хотим выполнять программу построчно, используем команду `next`.
  Перейдём к оператору `loop {}`:
])

```
(gdb) next
16          loop {}
```

#tr(
en: [
  And `_y` should now be initialized.
],
ru: [
  Теперь `_y` должна быть инициализирована.
])

```
(gdb) print _y
$5 = 42
```

#tr(
en: [
  Instead of printing the local variables one by one you can also use the
  `info locals` command:
],
ru: [
  Вместо того чтобы выводить локальные переменные по одной, можно
  использовать команду `info locals`:
])

```
(gdb) info locals
x = 42
_y = 42
(gdb)
```

#tr(
en: [
  If we use `next` again on top of the `loop {}` statement, we'll get
  stuck because the program will never pass that statement. Instead, we'll
  switch to the disassemble view with the `layout asm` command and advance
  one instruction at a time using `stepi`. You can always switch back into
  Rust source code view later by issuing the `layout src` command again.
],
ru: [
  Если снова вызвать `next` на операторе `loop {}`, мы застрянем, потому
  что программа никогда не пройдёт дальше этого оператора. Поэтому
  переключимся на вид дизассемблера командой `layout asm` и будем
  двигаться по одной инструкции с помощью `stepi`. Вернуться к исходному
  коду Rust можно в любой момент командой `layout src`.
])

#quote(block: true)[
#tr(
en: [
  *NOTE* If you used the `next` or `continue` command by mistake
  and GDB got stuck, you can get unstuck by hitting `Ctrl+C`.
],
ru: [
  *ПРИМЕЧАНИЕ* Если вы по ошибке вызвали `next` или `continue`, и
  GDB завис, выйти из этого состояния можно нажатием `Ctrl+C`.
])
]

```
(gdb) layout asm
```

#let (src, alt) = (
  "../assets/gdb-layout-asm.png",
  ts(
    en: "GDB session",
    ru: "Сеанс GDB",
  )
)
#if tgt == "html" {
  img(
    root_prefix + src,
    alt: alt,
  )
} else {
  figure(
    image(src),
    caption: alt,
  )
}

#tr(
en: [
  If you are not using the TUI mode, you can use the `disassemble /m`
  command to disassemble the program around the line you are currently at.
],
ru: [
  Если вы не используете режим TUI, можно воспользоваться командой
  `disassemble /m`, чтобы дизассемблировать программу вокруг текущей
  строки.
])

```
(gdb) disassemble /m
Dump of assembler code for function _ZN12init18__cortex_m_rt_main17h3e25e3afbec4e196E:
10      fn main() -> ! {
   0x0000010a <+0>:     sub     sp, #8
   0x0000010c <+2>:     movs    r0, #42 ; 0x2a

11          let _y;
12          let x = 42;
   0x0000010e <+4>:     str     r0, [sp, #0]

13          _y = x;
   0x00000110 <+6>:     str     r0, [sp, #4]

14
15          // infinite loop; just so we don't leave this stack frame
16          loop {}
=> 0x00000112 <+8>:     b.n     0x114 <_ZN12init18__cortex_m_rt_main17h3e25e3afbec4e196E+10>
   0x00000114 <+10>:    b.n     0x114 <_ZN12init18__cortex_m_rt_main17h3e25e3afbec4e196E+10>

End of assembler dump.
```

#tr(
en: [
  See the fat arrow `=>` on the left side? It shows the instruction the
  processor will execute next.
],
ru: [
  Видите жирную стрелку `=>` слева? Она показывает инструкцию, которую
  процессор выполнит следующей.
])

#tr(
en: [
  If not inside the TUI mode on each `stepi` command GDB will print the
  statement and the line number of the instruction the processor will
  execute next.
],
ru: [
  Если вы не в режиме TUI, после каждой команды `stepi` GDB выводит
  оператор и номер строки инструкции, которую процессор выполнит
  следующей.
])

```
(gdb) stepi
16          loop {}
(gdb) stepi
16          loop {}
```

#tr(
en: [
  One last trick before we move to something more interesting. Enter the
  following commands into GDB:
],
ru: [
  Напоследок ещё один приём, прежде чем перейдём к чему-то более
  интересному. Введите в GDB такие команды:
])

```
(gdb) monitor reset
(gdb) c
Continuing.

Breakpoint 1, init::__cortex_m_rt_main_trampoline () at src/05-meet-your-software/src/main.rs:9
9       #[entry]
(gdb)
```

#tr(
en: [
  We are now back at the beginning of `main`!
],
ru: [
  Теперь мы снова в начале `main`!
])

#tr(
en: [
  `monitor reset` will reset the microcontroller and stop it right at the
  program entry point. The following `continue` command will let the
  program run freely until it reaches the `main` function that has a
  breakpoint on it.
],
ru: [
  `monitor reset` сбросит микроконтроллер и остановит его прямо в точке
  входа в программу. Следующая команда `continue` позволит программе
  работать свободно, пока она не дойдёт до функции `main`, на которой
  стоит точка останова.
])

#tr(
en: [
  This combo is handy when you, by mistake, skipped over a part of the
  program that you were interested in inspecting. You can easily roll back
  the state of your program back to its very beginning.
],
ru: [
  Эта комбинация удобна, когда вы по ошибке пропустили часть программы,
  которую хотели посмотреть. Так легко откатить состояние программы к
  самому началу.
])

#quote(block: true)[
#tr(
en: [
  *The fine print*: This `reset` command doesn't clear or touch
  RAM. That memory will retain its values from the previous run. That
  shouldn't be a problem though, unless your program behavior depends on
  the value of _uninitialized_ variables --- but that's the
  definition of Undefined Behavior (UB).
],
ru: [
  *Мелкий шрифт*: команда `reset` не очищает и не трогает RAM. Эта
  память сохранит значения, оставшиеся от предыдущего запуска. Обычно это
  не проблема, если только поведение программы не зависит от значений
  _неинициализированных_ переменных, а это и есть определение
  неопределённого поведения (Undefined Behavior, UB).
])
]

#tr(
en: [
  We are done with this debug session. You can end it with the `quit`
  command.
],
ru: [
  На этом сеанс отладки заканчиваем. Завершить его можно командой `quit`.
])

```
(gdb) quit
A debugging session is active.

        Inferior 1 [Remote target] will be detached.

Quit anyway? (y or n) y
Detaching from program: $PWD/target/thumbv7em-none-eabihf/debug/meet-your-software, Remote target
Ending remote debugging.
[Inferior 1 (Remote target) detached]
```

#quote(block: true)[
#let ln_dashboard = link("https://github.com/cyrus-and/gdb-dashboard#gdb-dashboard")[gdb-dashboard]
#tr(
en: [
  *NOTE* If the default GDB CLI is not to your liking check out
  #ln_dashboard.
  It uses Python to turn the default GDB CLI into a dashboard that shows
  registers, the source view, the assembly view and other things.
],
ru: [
  *ПРИМЕЧАНИЕ* Если стандартный интерфейс командной строки GDB вам
  не по душе, посмотрите #ln_dashboard.
  Он использует Python, чтобы превратить командную строку GDB в панель,
  которая показывает регистры, исходный код, ассемблер и многое другое.
])
]

#tr(
en: [
  If you want to learn more about what GDB can do, check out the section
  #link(<how-to-use-gdb>)[How to use GDB].
],
ru: [
  Если хотите узнать больше о возможностях GDB, загляните в раздел
  #link(<how-to-use-gdb>)[Как пользоваться GDB].
])

#tr(
en: [
  What's next? The high level API I promised.
],
ru: [
  Что дальше? Обещанный API высокого уровня.
])
