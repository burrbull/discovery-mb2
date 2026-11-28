#import "../../config.typ": *

#h1((
  en: [Verify the installation],
  ru: [Проверка установки],
), offset: whole)
<verify-installation>

#tr(
en: [
  Let's verify that all the tools were installed correctly.
],
ru: [
  Давайте проверим, что все инструменты установлены правильно.
])

= #tr(
  en: [Verifying cargo-embed],
  ru: [Проверка cargo-embed],
)
<verifying-cargo-embed>

#tr(
en: [
  First, connect the micro:bit to your Computer using a USB cable.
],
ru: [
  Для начала подключите micro:bit к компьютеру с помощью USB-кабеля.
])

#tr(
en: [
  At least an orange LED right next to the USB port of the micro:bit
  should light up. Furthermore, if you have never flashed another program
  on to your micro:bit, the default program the micro:bit ships with
  should start blinking the red LEDs on its back: you can ignore them, or
  you can play with the demo app.
],
ru: [
  Как минимум должен загореться оранжевый светодиод рядом с USB-разъёмом
  micro:bit. Кроме того, если вы ещё не прошивали micro:bit другой
  программой, стандартная программа, которая на нём установлена, должна
  начать мигать красными светодиодами на задней стороне: их можно не
  замечать или поиграть с демонстрационным приложением.
])

#tr(
en: [
  Now let's see if probe-rs, and by extensions cargo-embed can see your
  micro:bit. You can do this by running the following command:
],
ru: [
  Теперь проверим, видит ли probe-rs, а значит и cargo-embed, ваш
  micro:bit. Для этого выполните команду:
])

```console
$ probe-rs list
The following debug probes were found:
[0]: BBC micro:bit CMSIS-DAP -- 0d28:0204:990636020005282030f57fa14252d446000000006e052820 (CMSIS-DAP)
```

#tr(
en: [
  Or if you want more information about the micro:bits debug capabilities
  then you can run:
],
ru: [
  Если же хотите узнать больше о возможностях отладки micro:bit,
  выполните:
])

```console
$ probe-rs info
Probing target via JTAG

Error identifying target using protocol JTAG: The probe does not support the JTAG protocol.

Probing target via SWD

Arm Chip with debug port Default:
Debug Port: DPv1, DP Designer: Arm Ltd
├── 0 MemoryAP
│   └── ROM Table (Class 1), Designer: Nordic VLSI ASA
│       ├── Cortex-M4 SCS   (Generic IP component)
│       │   └── CPUID
│       │       ├── IMPLEMENTER: Arm Ltd
│       │       ├── VARIANT: 0
│       │       ├── PARTNO: Cortex-M4
│       │       └── REVISION: 1
│       ├── Cortex-M3 DWT   (Generic IP component)
│       ├── Cortex-M3 FBP   (Generic IP component)
│       ├── Cortex-M3 ITM   (Generic IP component)
│       ├── Cortex-M4 TPIU  (Coresight Component)
│       └── Cortex-M4 ETM   (Coresight Component)
└── 1 Unknown AP (Designer: Nordic VLSI ASA, Class: Undefined, Type: 0x0, Variant: 0x0, Revision: 0x0)


Debugging RISC-V targets over SWD is not supported. For these targets, JTAG is the only supported protocol. RISC-V specific information cannot be printed.
Debugging Xtensa targets over SWD is not supported. For these targets, JTAG is the only supported protocol. Xtensa specific information cannot be printed.
```

#tr(
en: [
  Next, make sure you are in `src/03-setup` of this book's source code.
  Then run these commands:
],
ru: [
  Затем убедитесь, что вы находитесь в каталоге
  `discovery-mb2/src/03-setup` исходного кода книги, и выполните команды:
])

```
$ rustup target add thumbv7em-none-eabihf
$ cargo embed --target thumbv7em-none-eabihf
```

#tr(
en: [
  If everything works correctly cargo-embed should first compile the small
  example program in this directory, then flash it and finally open a nice
  text based user interface that prints Hello World.
],
ru: [
  Если всё работает правильно, cargo-embed сначала соберёт небольшую
  программу-пример из этого каталога, затем прошьёт её и, наконец, откроет
  текстовый интерфейс, который выводит «Hello World».
])

#tr(
en: [
  (If it does not, check out
  #link(<general-troubleshooting>)[general troubleshooting] instructions.)
],
ru: [
  (Если этого не произошло, обратитесь к
  #link(<general-troubleshooting>)[общим инструкциям по устранению неполадок].)
])

#tr(
en: [
  This output is coming from the small Rust program you just flashed on to
  your micro:bit. Everything is working properly and you can continue with
  the next chapters!
],
ru: [
  Этот вывод выдаёт небольшая программа на Rust, которую вы только что
  прошили на micro:bit. Всё работает как надо, и можно переходить к
  следующим главам!
])
