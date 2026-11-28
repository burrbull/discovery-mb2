#import "../../config.typ": *

#h1((
  en: [Send a string],
  ru: [Отправка строки],
), offset: whole)

#tr(
en: [
  The next task will be to send a whole string from the microcontroller to
  your computer.
],
ru: [
  Следующая задача --- отправить целую строку с микроконтроллера на ваш
  компьютер.
])

#let string = `"The quick brown fox jumps over the lazy dog."`
#tr(
en: [
  I want you to send the string #string from the
  microcontroller to your computer.
],
ru: [
  Отправьте строку #string с микроконтроллера на ваш компьютер.
])

#tr(
en: [
  It's your turn to write the program.
],
ru: [
  Теперь ваша очередь написать программу.
])
