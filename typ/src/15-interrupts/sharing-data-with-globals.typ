#import "../../config.typ": *

#h1((
  en: [Sharing Data With Globals],
  ru: [Совместное использование данных через глобальные переменные],
), offset: whole)

#quote(block: true)[
#let url_interrupts = "https://onevariable.com/blog/interrupts-is-threads"
#tr(
en: [
  *NOTE* This content is partially taken (with permission) from the
  blog post _#link(url_interrupts)[Interrupts Is Threads]_
  by James Munns, which contains more discussion about this topic.
],
ru: [
  *ПРИМЕЧАНИЕ* Этот материал частично взят (с разрешения автора) из
  статьи _#link(url_interrupts)[Interrupts Is Threads]_
  Джеймса Манса, в которой эта тема обсуждается подробнее.
])
]

#tr(
en: [
  As I mentioned previously, when an interrupt occurs we aren't passed any
  arguments and cannot return any result. This makes it hard for our
  program to interact with peripherals and other main program state.
  Before worrying about this bare-metal embedded problem, it is likely
  worth thinking about threads in "std" Rust.
],
ru: [
  Как я упоминал ранее, при прерывании нам не передают никаких аргументов
  и мы не можем вернуть никакого результата. Из-за этого программе трудно
  взаимодействовать с периферией и с состоянием основной программы. Прежде
  чем разбираться с этой проблемой «голого железа», стоит, вероятно,
  вспомнить про потоки в «std»-Rust.
])

== #tr(
  en: ["std" Rust: Sharing Data With A Thread],
  ru: [Rust «std»: совместное использование данных с потоком],
)

#tr(
en: [
  In "std" Rust, we also have to think about sharing data when we do
  things like spawn a thread.
],
ru: [
  В «std»-Rust тоже нужно думать о совместном использовании данных, когда,
  например, создаём поток.
])

#tr(
en: [
  When you want to _give_ something to a thread, you might pass it
  into a closure by ownership.
],
ru: [
  Если вы хотите _отдать_ что-то потоку, можно передать это в
  замыкание с передачей владения.
])

#raw(block: true, lang: "rust",
"// " + ts(
  en: "Create a string in our current thread",
  ru: "Создаём строку в текущем потоке",
) + "
let data = String::from(\"hello\");

// " + ts(
  en: "Now spawn a new thread, and GIVE it ownership of the string
// that we just created",
  ru: "Теперь создаём новый поток и ОТДАЁМ ему владение строкой,
// которую только что создали",
) + "
std::thread::spawn(move || {
    std::thread::sleep(std::time::Duration::from_millis(1000));
    println!(\"{data}\");
});
")

#tr(
en: [
  If you want to _share_ something, and still have access to it in
  the original thread, you usually can't pass a reference to it. If you do
  this:
],
ru: [
  Если же вы хотите _поделиться_ чем-то и сохранить доступ к этому в
  исходном потоке, обычно нельзя просто передать ссылку на него. Если
  сделать так:
])

#raw(block: true, lang: "rust",
"use std::{thread::{sleep, spawn}, time::Duration};

fn main() {
    // " + ts(
      en: "Create a string in our current thread",
      ru: "Создаём строку в текущем потоке",
    ) + "
    let data = String::from(\"hello\");
    
    // " + ts(
      en: "make a reference to pass along",
      ru: "Создаём ссылку, которую передадим дальше",
    ) + "
    let data_ref = &data;
    
    // " + ts(
      en: "Now spawn a new thread, and GIVE it ownership of the string
    // that we just created",
      ru: "Теперь создаём новый поток и ОТДАЁМ ему владение строкой,
    // которую только что создали",
    ) + "
    spawn(|| {
        sleep(Duration::from_millis(1000));
        println!(\"{data_ref}\");
    });
    
    println!(\"{data_ref}\");
}
")

#tr(
en: [
  you'll get an error like this:
],
ru: [
  вы получите ошибку примерно такого вида:
])

```text
error[E0597]: `data` does not live long enough
  --> src/main.rs:6:20
   |
3  |       let data = String::from("hello");
   |           ---- binding `data` declared here
...
6  |       let data_ref = &data;
   |                      ^^^^^ borrowed value does not live long enough
...
10 | /     spawn(|| {
11 | |         sleep(Duration::from_millis(1000));
12 | |         println!("{data_ref}");
13 | |     });
   | |______- argument requires that `data` is borrowed for `'static`
...
16 |   }
   |   - `data` dropped here while still borrowed
```

#tr(
en: [
  You need to _make sure the data lives long enough_ for both the
  current thread and the new thread you are creating. You can do this by
  putting it in an `Arc` (Atomically Reference Counted heap allocation)
  like this:
],
ru: [
  Нужно _убедиться, что данные живут достаточно долго_ и для текущего
  потока, и для нового потока, который вы создаёте. Этого можно добиться,
  поместив данные в `Arc` (Atomically Reference Counted heap allocation,
  выделение в куче с атомарным подсчётом ссылок), например так:
])

#raw(block: true, lang: "rust",
"use std::{sync::Arc, thread::{sleep, spawn}, time::Duration};

fn main() {
    // " + ts(
      en: "Create a string in our current thread",
      ru: "Создаём строку в текущем потоке",
    ) + "
    let data = Arc::new(String::from(\"hello\"));
    
    let handle = spawn({
        // " + ts(
          en: "Make a copy of the handle to GIVE to the new thread.
        // Both `data` and `new_thread_data` are pointing at the
        // same string!",
          ru: "Делаем копию дескриптора, которую ОТДАЁМ новому потоку.
        // `data` и `new_thread_data` указывают
        // на одну и ту же строку!",
        ) + "
        let new_thread_data = data.clone();
        move || {
            sleep(Duration::from_millis(1000));
            println!(\"{new_thread_data}\");
        }
    });
    
    println!(\"{data}\");
    // " + ts(
      en: "wait for the thread to stop",
      ru: "ждём, пока поток завершится",
    ) + "
    let _ = handle.join();
}
")

#tr(
en: [
  This is great! You can now access the data in both the main thread as
  long as you'd like. But what if you want to _mutate_ the data in
  both places?
],
ru: [
  Это здорово! Теперь вы можете сколько угодно обращаться к данным и в
  основном потоке, и в новом. Но что, если хочется _изменять_ данные
  в обоих местах?
])

#tr(
en: [
  For this, you will usually need some kind of "inner mutability" --- a
  type that doesn't require an `&mut` to modify. On the desktop, you'd
  typically reach for a type like `Mutex`, `lock()`-ing it to gain mutable
  access to the data.
],
ru: [
  Для этого обычно нужна какая-то форма «внутренней изменяемости» (inner
  mutability) --- тип, который не требует `&mut` для изменения. На
  десктопе обычно берут такой тип, как `Mutex`, и вызывают `lock()`, чтобы
  получить изменяемый доступ к данным.
])

#tr(
en: [
  That might look something like this:
],
ru: [
  Это может выглядеть примерно так:
])

#raw(block: true, lang: "rust",
"use std::{sync::{Arc, Mutex}, thread::{sleep, spawn}, time::Duration};

fn main() {
    // " + ts(
      en: "Create a string in our current thread",
      ru: "Создаём строку в текущем потоке",
    ) + "
    let data = Arc::new(Mutex::new(String::from(\"hello\")));
    
    // " + ts(
      en: "lock it from the original thread",
      ru: "блокируем её из исходного потока",
    ) + "
    {
        let guard = data.lock().unwrap();
        println!(\"{guard}\");
        // " + ts(
          en: "the guard is dropped here at the end of the scope!",
          ru: "guard освобождается здесь, в конце области видимости!",
        ) + "
    }
    
    let handle = spawn({
        // " + ts(
          en: "Make a copy of the handle, that you GIVE to the new thread.
        // Both `data` and `new_thread_data` are pointing at the
        // same `Mutex<String>`!",
          ru: "Делаем копию дескриптора, которую вы ОТДАЁТЕ новому потоку.
        // `data` и `new_thread_data` указывают
        // на один и тот же `Mutex<String>`!",
        ) + "
        let new_thread_data = data.clone();
        move || {
            sleep(Duration::from_millis(1000));
            {
                let mut guard = new_thread_data.lock().unwrap();
                // " + ts(
                  en: "we can modify the data!",
                  ru: "теперь мы можем менять данные!",
                ) + "
                guard.push_str(\" | thread was here! |\");                
                // " + ts(
                  en: "the guard is dropped here at the end of the scope!",
                  ru: "guard освобождается здесь, в конце области видимости!",
                ) + "
            }
        }
    });
    
    // " + ts(
      en: "wait for the thread to stop",
      ru: "ждём, пока поток завершится",
    ) + "
    let _ = handle.join();
    {
        let guard = data.lock().unwrap();
        println!(\"{guard}\");
        // " + ts(
          en: "the guard is dropped here at the end of the scope!",
          ru: "guard освобождается здесь, в конце области видимости!",
        ) + "
    }
}
")

#tr(
en: [
  If you run this code, you will see:
],
ru: [
  Если запустить этот код, вы увидите:
])

```text
hello
hello | thread was here! |
```

#tr(
en: [
  Why does "std" Rust make us do this? Rust is helping us out by making us
  think about two things:
  + The data lives long enough (potentially "forever"!)
  + Only one piece of code can mutably access the data at a time
],
ru: [
  Почему «std»-Rust заставляет нас так делать? Rust помогает, заставляя
  задуматься о двух вещах:
  + Данные живут достаточно долго (потенциально «вечно»!)
  + Только один фрагмент кода может изменять данные в каждый момент
  времени
])

#tr(
en: [
  If Rust allowed us to access data that might not live long enough, like
  data borrowed from one thread into another, things might go wrong. We
  might get corrupted data if the original thread ends or panics and then
  the second thread tries to access the data that is now invalid. If Rust
  allowed two pieces of code to try to mutate the same data at the same,
  we could have a data race, or the data could end up corrupted.
],
ru: [
  Если бы Rust позволял обращаться к данным, которые могут не прожить
  достаточно долго, например к данным, заимствованным из одного потока в
  другой, могли бы возникнуть проблемы. Мы могли бы получить повреждённые
  данные, если исходный поток завершится или упадёт в панику, а второй
  поток попытается обратиться к уже недействительным данным. Если бы Rust
  позволял двум фрагментам кода одновременно пытаться изменить одни и те
  же данные, возникла бы гонка данных (data race) или данные могли бы
  оказаться повреждены.
])

== #tr(
  en: [Embedded Rust: Sharing Data With An ISR],
  ru: [Embedded Rust: совместное использование данных с ISR],
)

#tr(
en: [
  In embedded Rust we care about the same things when it comes to sharing
  data with interrupt handlers! Similar to threads, interrupts can occur
  at any time, sort of like a thread waking up and accessing some shared
  data. This means that the data we share with an interrupt must live long
  enough, and we must be careful to ensure that our main code isn't in the
  middle of working with some data shared with an ISR when that ISR gets
  run and _also_ tries to work with the data!
],
ru: [
  В embedded Rust нас волнует то же самое, когда речь идёт о совместном
  использовании данных с обработчиками прерываний! Как и потоки,
  прерывания могут случиться в любой момент, примерно как если бы поток
  просыпался и обращался к каким-то общим данным. Это значит, что данные,
  которые мы разделяем с прерыванием, должны жить достаточно долго, и мы
  должны следить, чтобы основной код не работал с какими-то данными,
  общими с ISR, в тот момент, когда эта ISR запускается и _тоже_
  пытается с ними работать!
])

#tr(
en: [
  In fact, in embedded Rust, we model interrupts in a similar way that we
  model threads in Rust: the same rules apply, for the same reasons.
  However, in embedded Rust, we have some crucial differences:
  - Interrupts don't work exactly like threads: we set them up ahead of
    time, and they wait until some event happens (like a button being
    pressed, or a timer expiring). At that point they run, but without
    access to any passed-in context.
  - Interrupts can be triggered multiple times, once for each time that
    the event occurs.
],
ru: [
  Фактически в embedded Rust мы моделируем прерывания так же, как потоки в
  Rust: действуют те же правила по тем же причинам. Однако в embedded Rust
  есть некоторые важные отличия:
  - Прерывания работают не совсем как потоки: мы настраиваем их заранее, и
    они ждут, пока не случится какое-то событие (например, нажата кнопка
    или истёк таймер). В этот момент они выполняются, но без доступа к
    каким-либо переданным контекстам.
  - Прерывания могут срабатывать многократно: по одному разу на каждое
    наступление события.
])

#tr(
en: [
  Since we can't pass context to interrupts as function arguments, we need
  to find another place to store that data. In "bare metal" embedded Rust
  we don't have access to heap allocations: thus `Arc` and similar are not
  possibilities for us.
],
ru: [
  Поскольку мы не можем передавать контекст прерываниям как аргументы
  функции, нужно найти другое место для хранения этих данных. В «голом»
  (bare metal) embedded Rust у нас нет доступа к выделению памяти в куче:
  поэтому `Arc` и подобные типы нам не подходят.
])

#tr(
en: [
  Without the ability to pass things by value, and without a heap to store
  data, that leaves us with one place to put our shared data that our ISR
  can access: `static` globals.
],
ru: [
  Без возможности передавать значения и без кучи для хранения данных у нас
  остаётся одно место для общих данных, к которым может обратиться наша
  ISR: глобальные переменные `static`.
])

== #tr(
  en: [Embedded Rust ISR Data Sharing: The "Standard Method"],
  ru: [Совместное использование данных с ISR в Embedded Rust: «стандартный способ»],
)

#tr(
en: [
  Global variables are very much second-class citizens in Rust, with many
  limitations compared to local variables. You can declare a global state
  variable like this:
],
ru: [
  Глобальные переменные в Rust --- граждане второго сорта, с гораздо
  большим количеством ограничений, чем локальные переменные. Глобальную
  переменную состояния можно объявить так:
])

```rust
static COUNTER: usize = 0;
```

#tr(
en: [
  Of course, this isn't super-useful: you want to be able to mutate the
  `COUNTER`. You can say
],
ru: [
  Конечно, это не слишком полезно: вам нужно менять `COUNTER`. Можно
  написать
])

```rust
static mut COUNTER: usize = 0;
```

#tr(
en: [
  but now all accesses will be unsafe.
],
ru: [
  но тогда все обращения к ней будут `unsafe`.
])

```rust
unsafe { COUNTER += 1 };
```

#tr(
en: [
  The unsafety here is for a reason: imagine that in the middle of
  updating `COUNTER` an interrupt handler runs and also tries to update
  `COUNTER`. The usual chaos will ensue. Clearly some kind of locking is
  in order.
],
ru: [
  Небезопасность здесь не просто так: представьте, что посреди обновления
  `COUNTER` запускается обработчик прерывания и тоже пытается обновить
  `COUNTER`. Начнётся обычный хаос. Очевидно, что нужна какая-то
  блокировка.
])

#tr(
en: [
  The `critical-section` crate provides a sort of `Mutex` type, but with
  an unusual API and unusual operations. Examining the `Cargo.toml` for
  this chapter, you will see the feature `critical-section-single-core` on
  the `cortex-m` crate enabled. This feature asserts that there is only
  one processor core in this system, and that thus synchronization can be
  performed by simply _disabling interrupts_ across the critical
  section. If not in an interrupt, this will ensure that only the main
  program has access to the global. If in an interrupt, this will ensure
  that the main program cannot be accessing the global (program control is
  in the interrupt handler) and that no other higher-priority interrupt
  handler can fire.
],
ru: [
  Крейт `critical-section` предоставляет что-то вроде типа `Mutex`, но с
  необычным API и необычными операциями. Если посмотреть на `Cargo.toml`
  этой главы, вы увидите, что для крейта `cortex-m` включена функция
  `critical-section-single-core`. Она утверждает, что в системе только
  одно ядро процессора и что поэтому синхронизацию можно выполнить простым
  _отключением прерываний_ на время критической секции. Если код не в
  прерывании, это гарантирует, что только основная программа имеет доступ
  к глобальной переменной. Если код в прерывании, это гарантирует, что
  основная программа не может обращаться к глобальной переменной
  (управление у обработчика прерывания) и что никакое другое прерывание с
  более высоким приоритетом не сработает.
])

#tr(
en: [
  `critical_section::Mutex` is a bit weird in that it gives mutual
  exclusion but does not itself give mutability. To make the data mutable,
  you will need to protect an interior-mutable type --- usually `RefCell`
  --- with the mutex. This `Mutex` is also a bit weird in that you don't
  `.lock()` it. Instead, you initiate a critical section with a closure
  that receives a "critical section token" certifying that other program
  execution is prevented. This token can be passed to the `Mutex`'s
  `borrow()` method to allow access.
],
ru: [
  `critical_section::Mutex` немного странный: он обеспечивает взаимное
  исключение, но сам по себе не даёт изменяемости. Чтобы данные можно было
  менять, нужно защитить мьютексом тип с внутренней изменяемостью ---
  обычно `RefCell`. Этот `Mutex` также странен тем, что его не
  `.lock()`-ают. Вместо этого вы открываете критическую секцию с помощью
  замыкания, которое получает «токен критической секции», подтверждающий,
  что выполнение другой программы предотвращено. Этот токен можно передать
  методу `borrow()` у `Mutex`, чтобы получить доступ.
])

#tr(
en: [
  Putting it all together gives you the ability to share state between
  ISRs and the main program (`examples/count-once.rs`).
],
ru: [
  Собрав всё вместе, получаем возможность разделять состояние между ISR и
  основной программой (`examples/count-once.rs`):
])

#insert-code(read("examples/count-once.rs"))

#tr(
en: [
  You still cannot safely return from your ISR, but now you are in a
  position to do something about that: share the `GPIOTE` with the ISR so
  that the ISR can clear the interrupt.
],
ru: [
  Вы по-прежнему не можете безопасно вернуть управление из ISR, но теперь
  можно что-то с этим сделать: передать `GPIOTE` в ISR, чтобы она могла
  сбросить прерывание.
])

== #tr(
  en: [Sharing Peripherals (etc) With Globals],
  ru: [Совместное использование периферии (и не только) через глобальные переменные],
)

#tr(
en: [
  There's one more problem yet to solve: Rust globals must be initialized
  statically --- before the program starts. For the counter that was easy
  --- just initialize it to 0. If you want to share the `GPIOTE`
  peripheral, though, that won't work. The peripheral must be retrieved
  from the `Board` struct and set up once the program has started: there
  is no `const` initializer for this (nor can there reasonably be).
],
ru: [
  Остаётся решить ещё одну проблему: глобальные переменные Rust должны
  инициализироваться статически, то есть до запуска программы. Для
  счётчика это было легко: просто инициализировать нулём. Но если хочется
  разделить периферию `GPIOTE`, это не сработает. Периферию нужно взять из
  структуры `Board` и настроить уже после запуска программы: для неё нет
  `const`-инициализатора (да и не может быть разумного).
])

#tr(
en: [
  Let's rewrite the button counter a bit. First, move the actual count to
  be an `AtomicUsize`. This is a more natural type for this global anyhow.
  Next, add a global `GPIOTE_PERIPHERAL` variable using the `LockMut` type
  from the `critical-section-lock-mut` crate. This crate is a convenient
  wrapper for the pattern of the last section.
],
ru: [
  Перепишем счётчик кнопки немного. Сначала переведём сам счётчик в
  `AtomicUsize`. Это более естественный тип для такой глобальной
  переменной. Затем добавим глобальную переменную `GPIOTE_PERIPHERAL` с
  типом `LockMut` из крейта `critical-section-lock-mut`. Этот крейт ---
  удобная обёртка для шаблона из предыдущего раздела.
])

#tr(
en: [
  Now that the main program can set up the GPIOTE peripheral and then make
  it available to the interrupt handler, you can quit panicking and let
  the counter bump up on every button press. Move the count display into
  the main loop, to show that the count is shared between the interrupt
  handler and the rest of the program.
],
ru: [
  Теперь, когда основная программа может настроить периферию GPIOTE и
  передать её обработчику прерывания, можно перестать паниковать и
  позволить счётчику увеличиваться при каждом нажатии кнопки. Перенесём
  вывод счётчика в основной цикл, чтобы показать, что счётчик разделяется
  между обработчиком прерывания и остальной программой.
])

#tr(
en: [
  Give this example (`examples/count.rs`) a run and note that the count is
  bumped up 1 on every push of the MB2 A button.
],
ru: [
  Запустите этот пример (`examples/count.rs`) и обратите внимание, что
  счётчик увеличивается на 1 при каждом нажатии кнопки A на MB2.
])

#insert-code(read("examples/count.rs"))

#quote(block: true)[
#tr(
en: [
  *NOTE* It is always a good idea to compile examples involving
  interrupt handling with `--release`. Long interrupt handlers can lead to
  a lot of confusion.
],
ru: [
  *ПРИМЕЧАНИЕ* Всегда хорошая идея собирать примеры с обработкой
  прерываний с `--release`. Долгие обработчики прерываний могут привести к
  большой путанице.
])
]

#tr(
en: [
  Really, though, that `rprintln!()` in the interrupt handler is bad
  practice: while the interrupt handler is running the printing code,
  nothing else can move forward. Let's move the reporting to the main
  loop, just after the `wfi()` "wait for interrupt". The count will then
  be reported every time an interrupt handler finishes
  (`examples/count-bounce.rs`).
],
ru: [
  Впрочем, вызов `rprintln!()` в обработчике прерывания --- плохая
  практика: пока обработчик выполняет вывод, ничто другое не может
  продвинуться вперёд. Перенесём вывод в основной цикл, сразу после
  `wfi()`, «ожидания прерывания». Тогда счётчик будет выводиться каждый
  раз, когда обработчик прерывания завершится
  (`examples/count-bounce.rs`).
])

#insert-code(read("examples/count-bounce.rs"))

#tr(
en: [
  In this example the count is bumped up 1 on every push of the MB2 A
  button. Maybe. Especially if your MB2 is old (!), you may see a single
  press bump the counter by several. _This is not a software bug_.
  Mostly. In the next section, I'll talk about what might be going on and
  how we should deal with it.
],
ru: [
  В этом примере счётчик увеличивается на 1 при каждом нажатии кнопки A на
  MB2. Наверное. Особенно если ваш MB2 старый (!), одно нажатие может
  увеличить счётчик сразу на несколько. _Это не программная ошибка_.
  В основном. В следующем разделе я расскажу, что может происходить и как
  с этим бороться.
])
