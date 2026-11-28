#import "../../config.typ": *

#h1((
  en: [The challenge],
  ru: [Задание],
), offset: whole)

#tr(
en: [
  Now it's your turn to put polling into practice. Your task is to
  implement a simple program that uses button polling to display
  directional arrows based on user input:
  - If Button A is pressed, display a left arrow (←) on the LED matrix.
  - If Button B is pressed, display a right arrow (→) on the LED matrix.
  - If neither button is pressed, display a single lit LED at the center
    of the matrix.
],
ru: [
  Теперь ваша очередь применить опрос на практике. Ваша задача ---
  написать простую программу, которая опрашивает кнопки и показывает
  стрелки в зависимости от действий пользователя:
  - Если нажата кнопка A, показать на матрице светодиодов стрелку влево
    (←).
  - Если нажата кнопка B, показать стрелку вправо (→).
  - Если ни одна кнопка не нажата, показать один горящий светодиод в
    центре матрицы.
])

#tr(
en: [
  You'll need to:
  - Initialize the variables for the LED and the buttons.
  - Continuously poll Button A and Button B.
  - Update the LED display according to the button state with a clear
    indication of each state (left, right, or neutral).
],
ru: [
  Вам понадобится:
  - Инициализировать переменные для светодиодов и кнопок.
  - Постоянно опрашивать Button A и Button B.
  - Обновлять дисплей в зависимости от состояния кнопок, явно отражая
    каждое состояние (влево, вправо или нейтральное).
])

#tr(
en: [
  I hope you don't mess up! It's _so_ hard to share the road with
  people who don't use their turn signals properly.
],
ru: [
  Надеюсь, вы не ошибётесь! _Так_ тяжело делить дорогу с теми, кто не
  пользуется поворотниками как положено.
])
