#import "../../config.typ": *

#h1((
  en: [Send a single byte],
  ru: [Отправка одного байта],
), offset: whole)

#tr(
en: [
  Our first task will be to send a single byte from the microcontroller to
  the computer over the serial connection.
],
ru: [
  Наша первая задача --- отправить один байт с микроконтроллера на
  компьютер по последовательному соединению.
])

#tr(
en: [
  In order to do that we will use the following snippet (this one is
  already in `11-uart/examples/send-byte.rs`):
],
ru: [
  Для этого используем следующий фрагмент (он уже есть в
  `11-uart/examples/send-byte.rs`):
])

#insert-code(read("examples/send-byte.rs"))

#tr(
en: [
  You might notice that one of the libraries used here, the `serial_setup`
  module, is not from `crates.io`, but was written for this project. The
  purpose of `serial_setup` is to provide a nice wrapper around the UARTE
  peripheral. If you want, you can check out what exactly the module does,
  but it is not required to understand this chapter in general.
],
ru: [
  Возможно, вы заметили, что одна из используемых здесь библиотек, модуль
  `serial_setup`, не с `crates.io`, а написана специально для этого
  проекта. Назначение `serial_setup` --- дать удобную обёртку над
  периферией UARTE. Если хотите, можете посмотреть, что именно делает этот
  модуль, но для понимания главы в целом это не обязательно.
])

#tr(
en: [
  We'll next discuss the initialization of UARTE. The UARTE is initialized
  with this piece of code:
],
ru: [
  Далее рассмотрим инициализацию UARTE. UARTE инициализируется таким
  фрагментом кода:
])

```rs
uarte::Uarte::new(
    board.UARTE0,
    board.uart.into(),
    Parity::EXCLUDED,
    Baudrate::BAUD115200,
);
```

#tr(
en: [
  This function takes ownership of the UARTE peripheral representation in
  Rust (`board.UARTE0`) and the TX/RX pins on the board
  (`board.uart.into()`) so nobody else can mess with either the UARTE
  peripheral or our pins while we are using them. After that we pass two
  configuration options to the constructor: the baud rate (that one should
  be familiar) as well as an option called "parity". Parity is a way to
  allow serial communication lines to check whether the data they received
  was corrupted during transmission. We don't want to use that here so we
  simply exclude it. Then we wrap it up in the `UartePort` type so we can
  use it.
],
ru: [
  Эта функция забирает во владение представление периферии UARTE в Rust
  (`board.UARTE0`) и выводы TX/RX платы (`board.uart.into()`), так что
  никто другой не может вмешаться ни в периферию UARTE, ни в наши выводы,
  пока мы ими пользуемся. Затем конструктору передаются два параметра:
  скорость в бодах (с ней вы уже знакомы) и параметр «parity». Чётность
  (parity) --- это способ, с помощью которого линии последовательной связи
  проверяют, не были ли данные повреждены при передаче. Здесь он нам не
  нужен, поэтому мы его просто исключаем. Затем результат оборачивается в
  тип `UartePort`, чтобы им было удобно пользоваться.
])

#tr(
en: [
  After the initialization, we send our `X` (as ASCII byte value 88) via
  the newly created uart instance. These serial functions are "blocking":
  they wait for the data to be sent before returning. This is not always
  what is wanted: the microcontroller can do a lot of work while waiting
  for the byte to go out on the wire. However, in our case it is
  convenient and we didn't have other work to do anyway.
],
ru: [
  После инициализации отправляем нашу `X` (ASCII-код 88) через только что
  созданный экземпляр UART. Эти последовательные функции «блокирующие»:
  они ждут, пока данные будут отправлены, и только потом возвращают
  управление. Это не всегда то, что нужно: пока байт уходит по проводу,
  микроконтроллер мог бы выполнить много работы. Но в нашем случае это
  удобно, да и другой работы у нас всё равно нет.
])

#tr(
en: [
  Last but not least, we `flush()` the serial port. This is because the
  UARTE may decide to buffer output until it has received a certain number
  of bytes to send. Calling `flush()` forces it to write the bytes it
  currently has right now instead of waiting for more.
],
ru: [
  И наконец, мы вызываем `flush()` для последовательного порта. Дело в
  том, что UARTE может решить буферизовать вывод, пока не накопит
  определённое количество байтов для отправки. Вызов `flush()` заставляет
  его немедленно записать имеющиеся байты, вместо того чтобы ждать ещё.
])

= #tr(
  en: [Testing it],
  ru: [Проверка],
)

#tr(
en: [
  Before flashing this you should make sure to start your minicom/PuTTY as
  the data we receive via our serial communication is not backed up or
  anything: we have to view it live. Once your serial monitor is up you
  can flash the program just like in chapter 5:
],
ru: [
  Перед прошивкой убедитесь, что вы запустили minicom или PuTTY: данные,
  которые мы получаем через последовательную связь, никуда не сохраняются,
  их нужно смотреть сразу. Когда монитор порта будет запущен, прошейте
  программу так же, как в главе 5:
])

```
$ cargo embed --example send-byte
  (...)
```

#tr(
en: [
  And after the flashing is finished, you should see the character `X`
  show up on your minicom/PuTTY terminal, congrats!
],
ru: [
  После завершения прошивки в терминале minicom или PuTTY должен появиться
  символ `X`. Поздравляю!
])

#tr(
en: [
  If you missed it, you can hit the reset button on the back of the MB2.
  This will cause the program to start from the beginning and send an `X`
  again.
],
ru: [
  Если пропустили, можно нажать кнопку сброса на обратной стороне MB2.
  Программа начнёт работу сначала и снова отправит `X`.
])
