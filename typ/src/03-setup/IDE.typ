#import "../../config.typ": *

#h1((
  en: [Getting the most out of your IDE],
  ru: [Как получить максимум от IDE],
), offset: whole)

#tr(
en: [
  All code in this book assumes that you use a simple terminal to build
  your code, run it, and interact with it. It also makes no assumption
  about your text editor.
],
ru: [
  Весь код в этой книге предполагает, что вы используете простой терминал
  для сборки, запуска и взаимодействия с программой. Книга также ничего не
  предполагает о вашем текстовом редакторе.
])

#tr(
en: [
  However, you may have your favourite IDEs, providing you auto-complete,
  type annotation, your preferred shortcuts and much more. This section
  explains how to get the most out of your IDE using the code obtained
  from this book's repo.
],
ru: [
  Однако у вас может быть любимая IDE, которая предоставляет
  автодополнение, аннотации типов, привычные горячие клавиши и многое
  другое. В этом разделе рассказано, как получить максимум от IDE, работая
  с кодом из репозитория книги.
])

#h1((
  en: [IDE configuration],
  ru: [Настройка IDE],
), offset: whole)

#tr(
en: [
  Below, we explain how to configure your IDE to get the most out of this
  book. If your IDE is not listed below, please improve this book by
  adding a section, so that the next reader can get the best experience
  out of it.
],
ru: [
  Ниже объясняется, как настроить IDE, чтобы извлечь максимум из этой
  книги. Если вашей IDE нет в списке, пожалуйста, дополните книгу разделом
  о ней, чтобы следующие читатели тоже получили хороший опыт.
])

= #tr(
  en: [How to build with IntelliJ],
  ru: [Сборка в IntelliJ],
)

#tr(
en: [
  When editing the IntelliJ build configuration, here are a few
  non-default values:
  - You should edit the command.
    When this book tells you to run `cargo embed FLAGS`,
    You'll need to replace the default value `run` by the command `embed FLAGS`,
  - You should enable "Emulate terminal in output console".
    Otherwise, your program will fail to print text to a terminal
  - You should ensure that the working directory is `microbit/src/N-name`,
    with `N-name` being the directory of the chapter you are reading.
    You can not run from the `src` directory since it contains no cargo file.
],
ru: [
  При редактировании конфигурации сборки IntelliJ вот несколько значений,
  отличающихся от стандартных:
  - Нужно изменить команду. Когда книга
    предлагает выполнить `cargo embed FLAGS`, замените стандартное значение
    `run` на команду `embed FLAGS`,
  - Нужно включить «Emulate terminal in
    output console». Иначе программа не сможет выводить текст в терминал.
  - Убедитесь, что рабочий каталог --- `discovery-mb2/src/N-name`, где
    `N-name` --- каталог главы, которую вы читаете. Запускать из каталога
    `src` нельзя, так как в нём нет файла Cargo.
])
