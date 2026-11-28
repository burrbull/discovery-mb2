#import "../../config.typ": *

#h1((
  en: [Type safe manipulation],
  ru: [Типобезопасная работа с регистрами],
), offset: whole)

#tr(
en: [
  One of the registers of `P0`, the `IN` register, is documented as a
  read-only register.
],
ru: [
  Один из регистров `P0`, регистр `IN`, в документации описан как регистр
  только для чтения.
])

#quote(block: true)[
#tr(
en: [
  6.8.2.4 IN - Pages 145 and 146
],
ru: [
  6.8.2.4 «IN» --- стр. 145 и 146
])
]

#tr(
en: [
  Note that in the 'Access' column of the table, only the 'R' is given for
  this register. We are not supposed to write to this register or Bad
  Stuff May Happen.
],
ru: [
  Обратите внимание: в колонке «Access» таблицы для этого регистра указано
  только «R». Писать в него нельзя, иначе может случиться что-то плохое.
])

#tr(
en: [
  Registers have different read/write permissions. Some of them are write
  only, others can be read and written to and there must be others that
  are read only.
],
ru: [
  У регистров разные права доступа на чтение и запись. Одни доступны
  только для записи, другие --- и для чтения, и для записи, а третьи,
  очевидно, только для чтения.
])

#tr(
en: [
  Directly working with hexadecimal addresses is also error-prone. You
  already saw that trying to access an invalid memory address caused an
  exception which disrupted the execution of our program.
],
ru: [
  Работа с шестнадцатеричными адресами напрямую тоже чревата ошибками. Вы
  уже видели, что попытка обратиться к недопустимому адресу памяти вызвала
  исключение, которое нарушило выполнение программы.
])

#tr(
en: [
  Wouldn't it be nice if we had an API to manipulate registers in a "safe"
  manner? Ideally, the API should encode these three points I've
  mentioned: No messing around with the actual addresses, should respect
  read/write permissions and should prevent modification of the reserved
  parts of a register.
],
ru: [
  Было бы неплохо иметь API для работы с регистрами «безопасным» способом.
  В идеале этот API должен учитывать три пункта, о которых я говорил:
  никакой возни с реальными адресами, соблюдение прав на чтение и запись и
  защита зарезервированных битов регистра от изменения.
])

#tr(
en: [
  Well, we do! `registers::init()` actually returns a value that provides
  a type safe API to manipulate the registers of the `P0` and `P1` ports.
],
ru: [
  Что ж, такой API у нас есть! `registers::init()` возвращает значение,
  которое предоставляет типобезопасный API для работы с регистрами портов
  `P0` и `P1`.
])

#tr(
en: [
  As you may remember: a group of registers associated to a peripheral is
  called register block, and it's located in a contiguous region of
  memory. In this type safe API each register block is modeled as a
  `struct` where each of its fields represents a register. Each register
  field is a different newtype over e.g.~`u32` that exposes a combination
  of the following methods: `read`, `write` or `modify` according to its
  read/write permissions. Finally, these methods don't take primitive
  values like `u32`, instead they take yet another newtype that can be
  constructed using the builder pattern and that prevent the modification
  of the reserved parts of the register.
],
ru: [
  Как вы помните, группа регистров, связанная с периферией, называется
  блоком регистров и занимает непрерывную область памяти. В этом
  типобезопасном API каждый блок регистров описан как `struct`, где каждое
  поле соответствует регистру. Каждое поле регистра --- это отдельный
  newtype над, например, `u32`, который предоставляет набор методов
  `read`, `write` или `modify` в зависимости от прав доступа. Наконец, эти
  методы принимают не примитивные значения вроде `u32`, а ещё один
  newtype, который собирается по шаблону «строитель» (builder) и не
  позволяет менять зарезервированные биты регистра.
])

#tr(
en: [
  The best way to get familiar with this API is to port our running
  example to it (`examples/type-safe.rs`).
],
ru: [
  Лучший способ познакомиться с этим API --- перенести на него наш пример
  (`examples/type-safe.rs`).
])

#insert-code(read("examples/type-safe.rs"))

#tr(
en: [
  First thing you notice: There are no magic addresses involved. Instead
  we use a more human friendly way, `p0.out`, to refer to the `OUT`
  register in the `P0` port register block.
],
ru: [
  Первое, что вы заметите: никаких «магических» адресов здесь нет. Вместо
  них используется более понятная запись `p0.out` для обращения к регистру
  `OUT` в блоке регистров порта `P0`.
])

#let ln_modify = link("https://docs.rs/svd2rust/latest/svd2rust/#modify")[`modify`]
#tr(
en: [
  The register block has a #ln_modify
  method that takes a closure. Before this closure is called, the `OUT`
  register's value is read and passed to the closure as the `r` parameter.
  Given the value of `r`, you can manipulate `w` to the desired new value
  of the register using its methods. The result is written to the register
  once the closure returns. In our case, the current value of the register
  is also passed in the `w` parameter, allowing us to just manipulate `w`
  when we want to keep the rest of the register bits as is.
],
ru: [
  У блока регистров есть метод #ln_modify,
  который принимает замыкание. Перед вызовом этого замыкания значение
  регистра `OUT` читается и передаётся в замыкание как параметр `r`. Зная
  значение `r`, с помощью методов `w` вы задаёте нужное новое значение
  регистра. Результат записывается в регистр, когда замыкание возвращает
  управление. В нашем случае текущее значение регистра также передаётся в
  параметр `w`, поэтому можно менять только `w`, когда нужно сохранить
  остальные биты регистра без изменений.
])

#let ln_read = link("https://docs.rs/svd2rust/latest/svd2rust/#read")[`read`]
#let ln_write = link("https://docs.rs/svd2rust/latest/svd2rust/#write")[`write`]
#tr(
en: [
  The `modify` method is defined for registers that allow both write and
  read access. If you'd like to just read a register's value, but not
  update it, you can use the #ln_read method.
  Or, if you simply want to write a register value without reading,
  there's the #ln_write method.
],
ru: [
  Метод `modify` определён для регистров, которые допускают и чтение, и
  запись. Если нужно только прочитать значение регистра, не меняя его,
  используйте метод #ln_read. А если хотите просто записать значение
  в регистр, не читая его, есть метод #ln_write.
])

#tr(
en: [
  Read-only registers only expose `read`, and write-only registers only
  expose `write`. This prevents users from accessing a register in a way
  that's not allowed, and therefore you don't need to wrap the calls in an
  `unsafe` block. And you don't need to figure out the exact register
  address and bit positions yourself!
],
ru: [
  Регистры только для чтения предоставляют только `read`, а регистры
  только для записи --- только `write`. Так пользователь не может
  обратиться к регистру недопустимым способом, и поэтому вызовы не нужно
  оборачивать в блок `unsafe`. И вам не нужно самим вычислять точный адрес
  регистра и позиции битов!
])

#tr(
en: [
  Let's run this program! There's some interesting stuff we can do
  _while_ debugging the program.
],
ru: [
  Запустим эту программу! Во время отладки можно сделать кое-что
  интересное.
])

#tr(
en: [
  `p0` is a reference to the `P0` port's register block. `print p0` will
  return the base address of the register block, and `print *p0` will
  print its value.
],
ru: [
  `p0` --- это ссылка на блок регистров порта `P0`. Команда `print p0`
  выведет базовый адрес блока регистров, а `print *p0` --- его содержимое.
])

```
$ cargo run
(..)
Target halted
(gdb) set mem inaccessible-by-default off
(gdb) break main.rs:12
Breakpoint 4 at 0x162: main.rs:12. (2 locations)
(gdb) continue
Continuing.

Program received signal SIGINT, Interrupt.
cortex_m_rt::DefaultPreInit () at src/lib.rs:1058
1058    pub unsafe extern "C" fn DefaultPreInit() {}
(gdb) continue
Continuing.

Breakpoint 1, registers::__cortex_m_rt_main_trampoline () at src/07-registers/src/main.rs:7
7   #[entry]
(gdb) continue
Continuing.

Program received signal SIGINT, Interrupt.
registers::__cortex_m_rt_main () at src/07-registers/src/main.rs:8
8   fn main() -> ! {
(gdb) continue
Continuing.

Breakpoint 4.2, registers::__cortex_m_rt_main () at src/07-registers/src/main.rs:12
12      p0.out.modify(|_, w| w.pin21().set_bit());
(gdb) print *p0                                               ; ⬅️ Printing `*p0` here!
$1 = nrf52833_pac::p0::RegisterBlock {
  _reserved0: [0 <repeats 1284 times>],
  out: nrf52833_pac::generic::Reg<nrf52833_pac::p0::out::OUT_SPEC> {
    register: vcell::VolatileCell<u32> {
      value: core::cell::UnsafeCell<u32> {
        value: 0
      }
    },
    _marker: core::marker::PhantomData<nrf52833_pac::p0::out::OUT_SPEC>
  },
  outset: nrf52833_pac::generic::Reg<nrf52833_pac::p0::outset::OUTSET_SPEC> {
    register: vcell::VolatileCell<u32> {
      value: core::cell::UnsafeCell<u32> {
        value: 0
      }
    },
    _marker: core::marker::PhantomData<nrf52833_pac::p0::outset::OUTSET_SPEC>
  },
  outclr: nrf52833_pac::generic::Reg<nrf52833_pac::p0::outclr::OUTCLR_SPEC> {
    register: vcell::VolatileCell<u32> {
      value: core::cell::UnsafeCell<u32> {
        value: 0
      }
    },
    _marker: core::marker::PhantomData<nrf52833_pac::p0::outclr::OUTCLR_SPEC>
  },
  in_: nrf52833_pac::generic::Reg<nrf52833_pac::p0::in_::IN_SPEC> {
    register: vcell::VolatileCell<u32> {
      value: core::cell::UnsafeCell<u32> {
        value: 0
      }
    },
    _marker: core::marker::PhantomData<nrf52833_pac::p0::in_::IN_SPEC>
  },
  dir: nrf52833_pac::generic::Reg<nrf52833_pac::p0::dir::DIR_SPEC> {
    register: vcell::VolatileCell<u32> {
      value: core::cell::UnsafeCell<u32> {
        value: 3513288704
      }
    },
    _marker: core::marker::PhantomData<nrf52833_pac::p0::dir::DIR_SPEC>
  },
  dirset: nrf52833_pac::generic::Reg<nrf52833_pac::p0::dirset::DIRSET_SPEC> {
    register: vcell::VolatileCell<u32> {
      value: core::cell::UnsafeCell<u32> {
        value: 3513288704
      }
    },
    _marker: core::marker::PhantomData<nrf52833_pac::p0::dirset::DIRSET_SPEC>
  },
  dirclr: nrf52833_pac::generic::Reg<nrf52833_pac::p0::dirclr::DIRCLR_SPEC> {
    register: vcell::VolatileCell<u32> {
      value: core::cell::UnsafeCell<u32> {
        value: 3513288704
      }
    },
    _marker: core::marker::PhantomData<nrf52833_pac::p0::dirclr::DIRCLR_SPEC>
  },
  latch: nrf52833_pac::generic::Reg<nrf52833_pac::p0::latch::LATCH_SPEC> {
    register: vcell::VolatileCell<u32> {
      value: core::cell::UnsafeCell<u32> {
        value: 0
      }
    },
    _marker: core::marker::PhantomData<nrf52833_pac::p0::latch::LATCH_SPEC>
  },
  detectmode: nrf52833_pac::generic::Reg<nrf52833_pac::p0::detectmode::DETECTMODE_SPEC> {
    register: vcell::VolatileCell<u32> {
      value: core::cell::UnsafeCell<u32> {
        value: 0
      }
    },
    _marker: core::marker::PhantomData<nrf52833_pac::p0::detectmode::DETECTMODE_SPEC>
  },
  _reserved9: [0 <repeats 472 times>],
  pin_cnf: [nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    } <repeats 11 times>, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 3
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
--Type <RET> for more, q to quit, c to continue without paging--c
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 3
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 3
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 3
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 3
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 3
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 3
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 2
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 3
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }, nrf52833_pac::generic::Reg<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC> {
      register: vcell::VolatileCell<u32> {
        value: core::cell::UnsafeCell<u32> {
          value: 3
        }
      },
      _marker: core::marker::PhantomData<nrf52833_pac::p0::pin_cnf::PIN_CNF_SPEC>
    }]
}

```

#let url_lto = "https://en.wikipedia.org/wiki/Interprocedural_optimization"
#tr(
en: [
  All these newtypes and closures sound like they'd generate large,
  bloated programs.
  If you actually compile the program in release mode with #link(url_lto)[LTO]
  enabled, though, you'll see exactly the same instructions that the
  "unsafe" version that used `write_volatile` and hexadecimal addresses
  had!
],
ru: [
  Всё это обилие newtype и замыканий может показаться причиной раздутого
  кода. Однако если собрать программу в release-режиме с включённым
  #link(url_lto)[LTO],
  вы увидите в точности те же инструкции, что и в «небезопасной» версии,
  которая использовала `write_volatile` и шестнадцатеричные адреса!
])

#tr(
en: [
  Use `cargo objdump` to grab the assembler code to
  `release.type-safe.dump`:
],
ru: [
  Используйте `cargo objdump`, чтобы сохранить ассемблерный код в
  `release.type-safe.dump`:
])

```console
cargo objdump -q --release --example type-safe -- --disassemble --no-show-raw-insn  > release.type-safe.dump
```

#tr(
en: [
  Then search for `main` in `release.type-safe.dump`
],
ru: [
])

```
00000158 <main>:
     158:       push    {r7, lr}
     15a:       mov r7, sp
     15c:       bl  0x160 <registers::__cortex_m_rt_main::h0e9b57c6799332fd> @ imm = #0x0

00000160 <registers::__cortex_m_rt_main::h0e9b57c6799332fd>:
     160:       push    {r7, lr}
     162:       mov r7, sp
     164:       bl  0x192 <registers::init::hec71dddc40be11b5> @ imm = #0x2a
     168:       movw    r0, #0x504
     16c:       movt    r0, #0x5000
     170:       ldr r1, [r0]
     172:       orr r1, r1, #0x200000
     176:       str r1, [r0]
     178:       ldr r1, [r0]
     17a:       orr r1, r1, #0x80000
     17e:       str r1, [r0]
     180:       ldr r1, [r0]
     182:       bic r1, r1, #0x200000
     186:       str r1, [r0]
     188:       ldr r1, [r0]
     18a:       bic r1, r1, #0x80000
     18e:       str r1, [r0]
     190:       b   0x190 <registers::__cortex_m_rt_main::h0e9b57c6799332fd+0x30> @ imm = #-0x4
```

#tr(
en: [
  You can validate that this yields the exact same binary as the one with
  the calls to `ptr::read_volatile` and `ptr::write_volatile`.
],
ru: [
  Можно убедиться, что получается в точности тот же бинарник, что и при
  вызовах `ptr::read_volatile` и `ptr::write_volatile`.
])

#let ln_svd2rust = link("https://crates.io/crates/svd2rust")[svd2rust]
#tr(
en: [
  The best part of all this is that nobody had to write a single line of
  code to implement the GPIO API. All the code was automatically generated
  from a System View Description (SVD) file using the #ln_svd2rust tool.
  This SVD file is actually an XML file that microcontroller vendors provide
  and that contains the register maps of their microcontrollers.
  The file contains the layout of register blocks, the base addresses,
  the read/write permissions of each register, the layout of the registers,
  whether a register has reserved bits and lots of other useful information.
],
ru: [
  Лучше всего то, что никому не пришлось написать ни строчки кода для
  реализации API GPIO. Весь код был автоматически сгенерирован из файла
  System View Description (SVD) с помощью инструмента #ln_svd2rust.
  Этот файл SVD --- по сути XML-файл, который производители микроконтроллеров
  предоставляют и который содержит карту регистров их микроконтроллеров.
  В файле описаны расположение блоков регистров, базовые адреса,
  права на чтение и запись каждого регистра, структура регистров,
  наличие зарезервированных битов и множество другой полезной информации.
])
