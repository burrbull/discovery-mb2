#import "../../config.typ": *

#h1((
  en: [Snake game: final assembly],
  ru: [Игра «Змейка»: финальная сборка],
), offset: whole)

#tr(
en: [
  The code in our `src/main.rs` file brings all the previously-discussed
  machinery together to make our final game.
],
ru: [
  Код в нашем файле `src/main.rs` объединяет все рассмотренные ранее
  механизмы и создаёт итоговую игру.
])

#insert-code(read("src/main.rs"))

#tr(
en: [
  After initializing the board and its timer and RNG peripherals, we
  initialize a `Game` struct and a `Display` from the
  `microbit::display::blocking` module.
],
ru: [
  После инициализации платы, её таймера и генератора случайных чисел мы
  создаём структуру `Game` и `Display` из модуля
  `microbit::display::blocking`.
])

#tr(
en: [
  In our "game loop" (which runs inside of the "main loop" we place in our
  `main` function), we repeatedly perform the following steps:
  + Get a 5×5 array of bytes representing the grid. The `Game::get_matrix`
    method takes three integer arguments (which should be between 0 and 9,
    inclusive) which will, eventually, represent how brightly the head,
    tail and food should be displayed.
  + Display the matrix, for an amount of time determined by the
    `Game::step_len_ms` method. As currently implemented, this method
    basically provides for 1 second between steps, reducing by 200ms every
    time the player scores 5 points (eating 1 piece of food = 1 point),
    subject to a floor of 200ms.
  + Check the game status. If it is `Ongoing` (which is its initial
    value), run a step of the game and update the game state (including
    its `status` property). Otherwise, the game is over, so flash the
    current image three times, then show the player's score (represented
    as a number of illuminated LEDs corresponding to the score), and exit
    the game loop.
],
ru: [
  В нашем «игровом цикле» (он выполняется внутри «главного цикла» в
  функции `main`) мы многократно выполняем такие шаги:
  + Получить массив байтов 5×5, представляющий сетку. Метод
    `Game::get_matrix` принимает три целочисленных аргумента (от 0 до 9
    включительно), которые в итоге задают яркость головы, хвоста и еды.
  + Вывести матрицу на время, которое определяет метод
    `Game::step_len_ms`. В текущей реализации этот метод в основном задаёт
    1 секунду между шагами, уменьшая её на 200 мс каждый раз, когда игрок
    набирает 5 очков (одна съеденная еда = 1 очко), но не менее 200 мс.
  + Проверить статус игры. Если он `Ongoing` (его начальное значение),
    выполнить шаг игры и обновить состояние игры (включая свойство
    `status`). Иначе игра окончена: мигнуть текущим изображением три раза,
    затем показать счёт игрока (в виде количества горящих светодиодов,
    соответствующего счёту) и выйти из игрового цикла.
])

#tr(
en: [
  Our main loop just runs the game loop repeatedly, resetting the game's
  state after each iteration.
],
ru: [
  Главный цикл просто многократно запускает игровой цикл, сбрасывая
  состояние игры после каждой итерации.
])
