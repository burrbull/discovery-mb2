#import "../../config.typ": *

#h1((
  en: [Using the non-blocking display],
  ru: [Неблокирующий вывод на дисплей],
), offset: whole)

#tr(
en: [
  We will next display the snake and food on the LEDs of the MB2 screen.
  So far, we have used the blocking interface, which provides for LEDs to
  be either maximally bright or turned off. With this, a basic functioning
  snake game would be possible. But you might find that when the snake got
  a bit longer, it would be difficult to tell the snake from the food, and
  to tell which direction the snake was heading. Let's figure out how to
  allow the LED brightness to vary: we can make the snake's body a bit
  dimmer, which will help sort out the clutter.
],
ru: [
  Далее выведем змейку и еду на светодиоды экрана MB2. До сих пор мы
  пользовались блокирующим интерфейсом, который позволяет светодиодам либо
  гореть на полную яркость, либо быть выключенными. С ним вполне можно
  сделать простую рабочую игру «Змейка». Но если змейка станет немного
  длиннее, будет трудно отличить её от еды и понять, куда она движется.
  Разберёмся, как сделать яркость светодиодов переменной: например,
  сделать тело змейки чуть тусклее, и это поможет разобраться в картинке.
])

#tr(
en: [
  The `microbit` library makes available two different interfaces to the
  LED matrix. There is the blocking interface we've already seen in
  previous chapters. There is also a non-blocking interface which allows
  you to customise the brightness of each LED. At the hardware level, each
  LED is either "on" or "off", but the `microbit::display::nonblocking`
  module simulates ten levels of brightness for each LED by rapidly
  switching the LED on and off.
],
ru: [
  Крейт `microbit` предоставляет два разных интерфейса к светодиодной
  матрице. Есть блокирующий интерфейс, с которым мы уже работали в
  предыдущих главах. Есть и неблокирующий интерфейс, который позволяет
  настраивать яркость каждого светодиода. На уровне железа каждый
  светодиод либо «включён», либо «выключен», но модуль
  `microbit::display::nonblocking` имитирует десять уровней яркости для
  каждого светодиода, быстро включая и выключая его.
])

#tr(
en: [
  (There is no great reason the two display modes of the `microbit`
  library crate have to be separate and use separate code. A more complete
  design would allow either non-blocking or blocking use of a single
  display API with variable brightness levels and refresh rates specified
  by the user. Never assume that the stuff you have been handed is
  perfected, or even close. Always think about what you might do
  differently. For now, though, we'll work with what we have, which is
  adequate for our immediate purpose.)
],
ru: [
  (Нет особой причины, по которой два режима вывода в крейте `microbit`
  должны быть разделены и использовать разный код. Более полная
  конструкция позволила бы использовать один API дисплея как в
  блокирующем, так и в неблокирующем режиме, с уровнями яркости и частотой
  обновления, которые задаёт пользователь. Никогда не считайте, что то,
  что вам передали, отточено или хотя бы близко к этому. Всегда думайте о
  том, что можно было бы сделать иначе. Но пока будем работать с тем, что
  есть, --- этого достаточно для нашей текущей задачи.)
])

#tr(
en: [
  The code to interact with the non-blocking interface (`src/display.rs`)
  is pretty simple and will follow a similar structure to the code we used
  to interact with the buttons. This time we'll start at the top level.
],
ru: [
  Код для работы с неблокирующим интерфейсом (`src/display.rs`) довольно
  прост и устроен примерно так же, как код для работы с кнопками. На этот
  раз начнём с верхнего уровня.
])

= #tr(
  en: [Display module],
  ru: [Модуль display],
)

#insert-code(read("src/display.rs"))

#tr(
en: [
  First, we initialize a `microbit::display::nonblocking::Display` struct
  representing the LED display, passing it the board's `TIMER1` and
  `DisplayPins` peripherals. Then we store the display in a Mutex.
  Finally, we unmask the `TIMER1` interrupt.
],
ru: [
  Сначала создаём структуру `microbit::display::nonblocking::Display`,
  которая представляет светодиодный дисплей, передавая ей периферию
  `TIMER1` платы и `DisplayPins`. Затем сохраняем дисплей в Mutex.
  Наконец, разрешаем прерывание `TIMER1`.
])

= #tr(
  en: [Display API],
  ru: [API дисплея],
)

#tr(
en: [
  We then define a couple of convenience functions which allow us to
  easily set (or unset) the image to be displayed (`src/display/show.rs`).
],
ru: [
  Затем определяем несколько удобных функций, которые позволяют легко
  задавать (или сбрасывать) изображение на дисплее
  (`src/display/show.rs`).
])

#insert-code(read("src/display/show.rs"))

#tr(
en: [
  `display_image` takes an image and tells the display to show it. Like
  the `Display::show` method that it calls, this function takes a struct
  that implements the `tiny_led_matrix::Render` trait. That trait ensures
  that the struct contains the data and methods necessary for the
  `Display` to render it on the LED matrix. The two implementations of
  `Render` provided by the `microbit::display::nonblocking` module are
  `BitImage` and `GreyscaleImage`. In a `BitImage`, each "pixel" (or LED)
  is either illuminated or not (like when we used the blocking interface),
  whereas in a `GreyscaleImage` each "pixel" can have a different
  brightness.
],
ru: [
  `display_image` принимает изображение и велит дисплею его показать. Как
  и метод `Display::show`, который она вызывает, эта функция принимает
  структуру, реализующую трейт `tiny_led_matrix::Render`. Этот трейт
  гарантирует, что структура содержит данные и методы, нужные `Display`
  для вывода на светодиодную матрицу. Две реализации `Render`, которые
  предоставляет модуль `microbit::display::nonblocking`, --- это
  `BitImage` и `GreyscaleImage`. В `BitImage` каждый «пиксель» (или
  светодиод) либо светится, либо нет (как в блокирующем интерфейсе), тогда
  как в `GreyscaleImage` каждый «пиксель» может иметь свою яркость.
])

#tr(
en: [
  `clear_display` does exactly as the name suggests.
],
ru: [
  `clear_display` делает именно то, что следует из названия.
])

= #tr(
  en: [Display interrupt handling],
  ru: [Обработка прерываний дисплея],
)

#tr(
en: [
  Finally, we use the `interrupt` macro to define a handler for the
  `TIMER1` interrupt. This interrupt fires many times a second, and this
  is what allows the `Display` to rapidly cycle the different LEDs on and
  off to give the illusion of varying brightness levels. All our handler
  code does is call the `Display::handle_display_event` method, which
  handles this (`src/display/interrupt.rs`).
],
ru: [
  Наконец, с помощью макроса `interrupt` определяем обработчик прерывания
  `TIMER1`. Это прерывание срабатывает много раз в секунду, и именно оно
  позволяет `Display` быстро включать и выключать разные светодиоды,
  создавая иллюзию переменной яркости. Весь наш код обработчика просто
  вызывает метод `Display::handle_display_event`, который всё и делает
  (`src/display/interrupt.rs`).
])

#insert-code(read("src/display/interrupt.rs"))

#tr(
en: [
  Now we can understand how our `main` function will do display: we will
  call `init_display` and use the new functions we have defined to
  interact with it.
],
ru: [
  Теперь понятно, как наша функция `main` будет работать с дисплеем: мы
  вызовем `init_display` и будем использовать новые функции, чтобы с ним
  взаимодействовать.
])
