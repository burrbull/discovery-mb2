#import "../../config.typ": *

#h1((
  en: [Reverse a string],
  ru: [Переворот строки],
), offset: whole)

#tr(
en: [
  Alright, next let's make the server more interesting by having it
  respond to the client with the reverse of the text that they sent. The
  server will respond to the client every time they press the ENTER key.
  Each server response will be in a new line.
],
ru: [
  Ну что ж, сделаем сервер поинтереснее: пусть он отвечает клиенту
  перевёрнутым текстом, который тот прислал. Сервер будет отвечать каждый
  раз, когда клиент нажмёт клавишу ENTER. Каждый ответ сервера будет
  выводиться с новой строки.
])

#let ln_vec = link("https://docs.rs/heapless/latest/heapless/struct.Vec.html")[`heapless::Vec`]
#tr(
en: [
  This time you'll need a buffer; you can use #ln_vec.
  Here's the starter code:
],
ru: [
  На этот раз понадобится буфер; можно использовать #ln_vec.
  Вот стартовый код:
])

#raw(block: true, lang: "rust",
"#![no_main]
#![no_std]

use cortex_m_rt::entry;
use core::fmt::Write;
use heapless::Vec;
use rtt_target::rtt_init_print;
use panic_rtt_target as _;

use microbit::{
    hal::prelude::*,
    hal::uarte,
    hal::uarte::{Baudrate, Parity},
};

mod serial_setup;
use serial_setup::UartePort;

#[entry]
fn main() -> ! {
    rtt_init_print!();
    let board = microbit::Board::take().unwrap();

    let mut serial = {
        let serial = uarte::Uarte::new(
            board.UARTE0,
            board.uart.into(),
            Parity::EXCLUDED,
            Baudrate::BAUD115200,
        );
        UartePort::new(serial)
    };

    // " + ts(
        en: "A buffer with 32 bytes of capacity",
        ru: "Буфер ёмкостью 32 байта",
    ) + "
    let mut buffer: Vec<u8, 32> = Vec::new();

    loop {
        buffer.clear();

        // " + ts(
        en: "TODO Receive a user request. Each user request ends with ENTER
        // NOTE `buffer.push` returns a `Result`. Handle the error by responding
        // with an error message.

        // TODO Send back the reversed string",
        ru: "TODO Принять запрос пользователя. Каждый запрос заканчивается нажатием ENTER
        // NOTE `buffer.push` возвращает `Result`. Обработайте ошибку, ответив
        // сообщением об ошибке.

        // TODO Отправить обратно строку в обратном порядке",
    ) + "
    }
}
")

