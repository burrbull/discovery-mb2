#import "../../config.typ": *

#h1((
  en: [Board support crate],
  ru: [Крейт поддержки платы],
), offset: whole)
<board-support-crate>

#tr(
en: [
  Working directly with the PAC and HAL is pretty neat. Most Arm MCUs and
  many other MCUs that Rust can compile for have a PAC crate. If you are
  working with one that does not, writing a PAC crate can be tedious but
  is pretty straightforward. Many MCUs that have a PAC crate also have a
  HAL crate --- again, it's mostly just tedious work to build one if it is
  absent. Code written at the PAC and HAL level gives access to the fine
  details of the MCU.
],
ru: [
  Работать напрямую с PAC и HAL --- довольно здорово. У большинства
  Arm-микроконтроллеров и у многих других MCU, под которые умеет собирать
  Rust, есть PAC-крейт. Если для вашего MCU его нет, написать PAC-крейт
  может быть утомительно, но в целом это несложно. У многих MCU с
  PAC-крейтом есть и HAL-крейт; если его нет, его тоже придётся писать, и
  опять же работа довольно рутинная. Код на уровне PAC и HAL даёт доступ к
  тонким деталям MCU.
])

#tr(
en: [
  As we have seen, though, it becomes pretty annoying to keep track of
  just what is going on at the interface between our nRF52833 and the rest
  of our MB2. We have had to read schematics and whatnot to see how to use
  our off-board hardware.
],
ru: [
  Однако, как мы уже видели, довольно неудобно постоянно следить за тем,
  что происходит на стыке нашего nRF52833 и остальной части MB2. Нам
  приходилось читать схемы и прочие документы, чтобы понять, как
  пользоваться остальным оборудованием платы.
])

#tr(
en: [
  A "board support crate" --- known in the non-Rust embedded community as
  a Board Support Package (BSP) --- is a crate built on top of the HAL and
  PAC for a board to abstract away the details and provide conveniences.
  The board support crate we have been working with is the `microbit-v2`
  crate.
],
ru: [
  «Крейт поддержки платы» (в не-Rust-сообществе встраиваемых систем
  известный как Board Support Package, BSP) --- это крейт, построенный
  поверх HAL и PAC для конкретной платы; он скрывает подробности и
  предоставляет удобные средства. Крейт поддержки платы, с которым мы
  работали, --- это крейт `microbit-v2`.
])

#tr(
en: [
  Let's use `microbit-v2` to get a final, cleaned up blinky
  (`src/main.rs`).
],
ru: [
  Используем `microbit-v2`, чтобы получить окончательную, аккуратную
  мигалку (`src/main.rs`).
])

#insert-code(read("src/main.rs"))

#tr(
en: [
  In this case, we haven't changed much. Our board support crate has
  hidden the PAC (for now). More importantly, it has done so by letting us
  just use reasonable names for the row and column GPIO pins for the LED.
],
ru: [
  В этот раз мы изменили немного. Наш крейт поддержки платы скрыл PAC
  (пока что). Что важнее, он сделал это, позволив нам просто использовать
  понятные имена для строк и столбцов GPIO-выводов светодиода.
])

#tr(
en: [
  The `microbit-v2` crate provides even fancier support for those
  "display" LEDs. We will see this support used soon to do things more fun
  than blinky.
],
ru: [
  Крейт `microbit-v2` предоставляет ещё более продвинутую поддержку для
  светодиодного «дисплея». Скоро мы увидим, как она используется для задач
  поинтереснее мигалки.
])
