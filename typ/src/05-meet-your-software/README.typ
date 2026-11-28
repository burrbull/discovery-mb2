#import "../../config.typ": *

#h1((
  en: [Meet your software],
  ru: [Знакомство с программным обеспечением],
))

#tr(
en: [
  In this chapter we will learn how to build, run and debug some
  _very_ simple programs. The goal here is not to get into the
  details of MB2 Rust programming (yet), but to just familiarize yourself
  with the mechanics of the process.
],
ru: [
  В этой главе мы научимся собирать, запускать и отлаживать несколько
  _очень_ простых программ. Цель --- не углубляться в детали
  программирования MB2 на Rust (пока), а просто освоить сам процесс.
])

#tr(
en: [
  First, a quick note about the conventions used in the rest of this book.
  We expect you to get a copy of the whole book with
],
ru: [
  Сначала короткое пояснение об условных обозначениях, которые
  используются в остальной части книги. Предполагается, что вы получите
  копию репозитория со всеми книгами сборника с помощью команды:
])

```
git clone http://github.com/rust-embedded/discovery-mb2
```

#tr(
en: [
  The book's "source code" is in `discovery-mb2/mdbook/src`. You should go
  there in your copy and look around a bit. Each chapter directory has
  both the source Markdown text _and_ the complete source for all the
  programs in that chapter. When we refer to some path like `src/main.rs`,
  we mean that place starting from the chapter you are working in. For
  example, your `discovery-mb2` has a file called
  `mdbook/src/05-meet-your-software/examples/init.rs`. We will refer to
  that file as just `examples/init.rs` in this chapter.
],
ru: [
  «Исходный код» книги находится в каталоге `discovery-mb2/src` этого
  репозитория. Зайдите туда в своей копии и осмотритесь. В каталоге каждой
  главы есть и исходный текст в Markdown, _и_ полный исходный код
  всех программ этой главы. Когда мы упоминаем путь вида `src/main.rs`,
  имеется в виду место относительно главы, с которой вы работаете.
  Например, в вашей копии есть файл
  `discovery-mb2/src/05-meet-your-software/examples/init.rs`. В этой главе
  мы будем называть его просто `examples/init.rs`.
])

#tr(
en: [
  There are two basic kinds of Rust code: "binary" executable programs,
  and "library" code. The library code won't play a huge role in this
  book. Binary program source code can live in one of several places:
  - A program in `src/main.rs` will be automatically compiled and run by
    `cargo embed` or `cargo run`. No special flags are needed.
  - A program in `examples/foo.rs` can be compiled and run by
    `cargo embed --example foo` or `cargo run --example foo`.
  - A program in `src/bin/bar.rs` can be compiled and run by
    `cargo embed --bin bar` or `cargo run --bin bar`.
],
ru: [
  Есть два основных вида кода на Rust: исполняемые программы («binary») и
  библиотечный код («library»). Библиотечный код в этой книге большой роли
  играть не будет. Исходный код исполняемых программ может находиться в
  одном из нескольких мест:
  - Программа в `src/main.rs` будет автоматически собрана и запущена
    командой `cargo embed` или `cargo run`. Специальные флаги не нужны.
  - Программу в `examples/foo.rs` можно собрать и запустить командой
    `cargo embed --example foo` или `cargo run --example foo`.
  - Программу в `src/bin/bar.rs` можно собрать и запустить командой
    `cargo embed --bin bar` или `cargo run --bin bar`.
])

#tr(
en: [
  This is confusing, but it's a standard convention of Cargo.
],
ru: [
  Это может запутать, но это стандартное соглашение Cargo.
])

#tr(
en: [
  Now let's move on and work with all this.
],
ru: [
  Теперь перейдём к делу и поработаем со всем этим.
])
