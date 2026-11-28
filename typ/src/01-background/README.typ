#import "../../config.typ": *

#h1((en: [Background]))

#tr((
en: [
  You are about to write "bare-metal" Rust for a microcontroller. Maybe
  you have never done anything like this before.
  That's _fantastic_ --- welcome to an awesome adventure!
]))

#tr((
en: [
  We should start by answering some basic questions you might have.
]))
- #tr((
  en: [
    *What's a microcontroller?*
  ]))

  #tr((
  en: [
    A microcontroller is a _system_ on a chip. Whereas your computer
    is made up of several discrete components: a processor, RAM, storage,
    an Ethernet port, etc.; a microcontroller has all those types of
    components built into a single "chip" or package. This makes it
    possible to build systems with fewer parts.
  ]))
- #tr((
  en: [
    *What can you do with a microcontroller?*
  ]))

  #tr((
  en: [
    Lots of things! Microcontrollers are the central part of what are
    known as "_embedded_ systems". Embedded systems are everywhere,
    but you don't usually notice them. They control the machines that wash
    your clothes, print your documents, and cook your food. Embedded
    systems keep the buildings that you live and work in at a comfortable
    temperature, and control the components that make the vehicles you
    travel in stop and go.
  ]))

  #tr((
  en: [
    Most embedded systems operate without user intervention. Even if they
    expose a user interface like a washing machine does; most of their
    operation is done on their own.
  ]))

  #tr((
  en: [
    Embedded systems are often used to _control_ a physical process.
    To make this possible, they have one or more devices to tell them
    about the state of the world ("sensors"), and one or more devices
    which allow them to change things ("actuators"). For example, a
    building climate control system might have:
    - Sensors which measure temperature and humidity in various locations.
    - Actuators which control the speed of fans.
    - Actuators which cause heat to be added or removed from the building.
  ]))
- #tr((
  en: [
    *When should I use a microcontroller?*
  ]))

  #tr((
  en: [
    Many of the embedded systems listed above could be implemented with a
    computer running Linux (for example a "Raspberry Pi"). Why use a
    microcontroller instead? Sounds like it might be harder to develop a
    program.
  ]))

  #tr((
  en: [
    Some reasons might include:
    - _Cost_: A microcontroller is much cheaper than a general
      purpose computer. Not only is the microcontroller cheaper; it also
      requires many fewer external electrical components to operate. This
      makes Printed Circuit Boards (PCB) smaller and cheaper to design and
      manufacture.
    - _Power consumption_: Most microcontrollers consume a fraction
      of the power of a full blown processor. For applications which run
      on batteries, that makes a huge difference.
    - _Responsiveness_: To accomplish their purpose, some embedded
      systems must always react within a limited time interval (e.g.~the
      "anti-lock" braking system of a car). If the system misses this type
      of _deadline_, a catastrophic failure might occur. Such a
      deadline is called a "hard real time" requirement. An embedded
      system which is bound by such a deadline is referred to as a "hard
      real-time system". A general purpose computer and OS usually has
      many software components which share the computer's processing
      resources. This makes it harder to guarantee execution of a program
      within tight time constraints.
    - _Reliability_. In systems with fewer components (both hardware
      and software), there is less to go wrong!
  ]))
- #tr((
  en: [
    *When should I _not_ use a microcontroller?*
  ]))

  #tr((
  en: [
    Microcontrollers are often not great at heavy computational work. To
    keep their cost and power consumption low, microcontrollers have
    limited computational resources available to them.
  ]))

  #tr((
  en: [
    Microcontrollers can typically execute fewer instructions per second
    than "big" processors. The slowest parts might run at "only" a few
    million instructions per second. In addition, the amount of work per
    instruction is typically lower. Microcontroller parts are typically
    "32 bit", but "16 bit" parts are not uncommon: this may mean more
    instructions to work with typical Rust datatypes. Most
    microcontrollers have no or little "cache", meaning instructions can
    run only as fast as main memory can be accessed.
  ]))

  #tr((
  en: [
    Some microcontrollers don't have hardware support for floating point
    operations. On those devices, performing a simple addition of single
    precision numbers can take hundreds of CPU cycles.
  ]))

  #tr((
  en: [
    Finally, microcontrollers typically come with limited memory. Memory
    sizes may be as small as 16KB for program instructions and 4KB for
    data, making programming for these systems quite challenging. While
    the internal memory size per unit cost and power consumption is
    constantly increasing, the processor we will work with still has
    "only" 512KB for program instructions and 256KB for data --- far less
    than that of a "real computer".
  ]))
- #tr((
  en: [
    *Why use Rust and not C?*
  ]))

  #tr((
  en: [
    Hopefully, I don't need to convince you here as you are probably
    familiar with the language differences between Rust and C. One point I
    do want to bring up is package management. C lacks an official, widely
    accepted package management solution whereas Rust has Cargo. This
    makes development _much_ easier. And, IMO, easy package
    management encourages code reuse because libraries can be easily
    integrated into an application which is also a good thing as libraries
    get more "battle testing".
  ]))
- #tr((
  en: [
    *Why should I not use Rust?*
  ]))

  #tr((
  en: [
    Or why should I prefer C over Rust?
  ]))

  #let url_rtos = "https://github.com/rust-embedded/awesome-embedded-rust#real-time-operating-system-rtos"
  #tr((
  en: [
    The C ecosystem is more mature. Off-the-shelf solutions for several
    problems already exist. If you need to control a time sensitive
    process, you can grab one of the existing commercial Real Time
    Operating Systems (RTOS) out there and solve your problem. There are
    no commercial, production-grade RTOSes in Rust (as of this writing) so
    you would have to either create one yourself or try one of the ones
    that are in development. You can find a list of those in the
    #link(url_rtos)[Awesome Embedded Rust] repository.
  ]))
