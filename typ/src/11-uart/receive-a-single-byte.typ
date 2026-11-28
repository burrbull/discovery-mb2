#import "../../config.typ": *

#h1((
  en: [Receive a single byte],
  ru: [Приём одного байта],
), offset: whole)

#tr(
en: [
  So far we can send data from the microcontroller to your computer. It's
  time to try the opposite: receiving data from your computer
  (`examples/receive-byte.rs`).
],
ru: [
  Пока что мы умеем отправлять данные с микроконтроллера на компьютер.
  Пора попробовать обратное: принимать данные с компьютера
  (`examples/receive-byte.rs`).
])

#insert-code(read("examples/receive-byte.rs"))

#tr(
en: [
  The only part that changed, compared to our send byte program, is the
  loop at the end of `main()`. Here we use the `serial.read()` function in
  order to wait until a byte is available and read it. Then we print that
  byte into our RTT debugging console to see whether stuff is actually
  arriving.
],
ru: [
  По сравнению с программой отправки байта изменилась только часть ---
  цикл в конце `main()`. Здесь мы используем функцию `serial.read()`,
  чтобы дождаться доступности байта и прочитать его. Затем выводим этот
  байт в нашу отладочную консоль RTT, чтобы проверить, действительно ли
  данные поступают.
])

#tr(
en: [
  Note that if you flash this program and start typing characters inside
  `minicom` to send them to your microcontroller you'll only be able to
  see numbers inside your RTT console since we are not converting the `u8`
  we received into an actual `char`. Since the conversion from `u8` to
  `char` is quite simple, I'll leave this task to you if you really do
  want to see the characters inside the RTT console.
],
ru: [
  Обратите внимание: если вы прошьёте эту программу и начнёте печатать
  символы в `minicom`, чтобы отправить их микроконтроллеру, в консоли RTT
  вы увидите только числа: мы не преобразуем полученный `u8` в настоящий
  `char`. Поскольку преобразование из `u8` в `char` довольно простое,
  оставлю эту задачу вам, если действительно хотите видеть символы в
  консоли RTT.
])
