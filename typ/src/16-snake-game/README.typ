#import "../../config.typ": *

#h1((
  en: [Snake game],
  ru: [Игра «Змейка»],
))
<snake-game>

#let wiki_snake_game = "https://en.wikipedia.org/wiki/Snake_(video_game_genre)"
#tr(
en: [
  We're now going to implement a basic #link(wiki_snake_game)[snake]
  game that you can play on an MB2 using its 5×5 LED matrix as a display
  and its two buttons as controls. In doing so, we will build on some of
  the concepts covered in the earlier chapters of this book, and also
  learn about some new peripherals and concepts.
],
ru: [
  Теперь мы реализуем простую игру #link(wiki_snake_game)[«Змейка»],
  в которую можно играть на MB2: светодиодная матрица 5×5 служит экраном,
  а две кнопки --- органами управления. Попутно мы будем опираться на
  понятия из предыдущих глав этой книги, а также познакомимся с новой
  периферией и новыми концепциями.
])

= #tr(
  en: [Modularity],
  ru: [Модульность],
)

#let url_modules = "https://doc.rust-lang.org/book/ch07-02-defining-modules-to-control-scope-and-privacy.html"
#tr(
en: [
  The source code here is more modular than it probably should be. This
  fine-grained modularity allows us to look at the source code a little at
  a time. We will build the code bottom-up: we will first build three
  modules --- `game`, `controls` and `display`, and then compose these to
  build the final program. Each module will have a top-level source file
  and one or more included source files: for example, the `game` module
  will consist of `src/game.rs`, `src/game/coords.rs`,
  `src/game/movement.rs`, etc. The Rust `mod` statement is used to combine
  the various components of the module. _The Rust Programming
  Language_ has a good #link(url_modules)[description]
  of Rust's module system.
],
ru: [
  Исходный код здесь модульнее, чем, вероятно, следовало бы. Такая мелкая
  модульность позволяет разбирать код понемногу. Мы будем строить код
  снизу вверх: сначала создадим три модуля --- `game`, `controls` и
  `display`, а затем соберём из них итоговую программу. У каждого модуля
  будет главный файл и один или несколько подключаемых файлов: например,
  модуль `game` состоит из `src/game.rs`, `src/game/coords.rs`,
  `src/game/movement.rs` и т. д. Для объединения частей модуля
  используется оператор Rust `mod`.
  В книге _The Rust Programming Language_ есть хорошее
  #link(url_modules)[описание] системы модулей Rust.
])
