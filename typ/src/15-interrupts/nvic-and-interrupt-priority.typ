#import "../../config.typ": *

= #tr((
  en: [NVIC and Interrupt Priority],
))
<nvic-and-interrupt-priority>

#tr((
en: [
  We've seen that interrupts make our processor immediately jump to
  another function in the code, but what's going on behind the scenes to
  allow this to happen? In this section we'll cover some technical details
  that won't be necessary for the rest of the book, so feel free to skip
  ahead if you're not interested.
]))

== #tr((
  en: [The Interrupt Controller],
))

#tr((
en: [
  Interrupts allow the processor to respond to peripheral events such as a
  GPIO input pin changing state, a timer completing its cycle, or a UART
  receiving a new byte. The peripheral contains circuitry that notices the
  event and informs a dedicated interrupt-handling peripheral. On Arm
  processors, the interrupt-handling peripheral is called the NVIC --- the
  Nested Vector Interrupt Controller.
]))

#quote(block: true)[
#tr((
en: [
  *NOTE* On other microcontroller architectures such as RISC-V the
  names and details discussed here will differ, but the underlying
  principles are generally very similar.
]))
]

#tr((
en: [
  The NVIC can receive requests to trigger an interrupt from many
  peripherals. It's even common for a peripheral to have multiple possible
  interrupts, for example a GPIO port having an interrupt for each pin, or
  a UART having both a "data received" and "data finished transmission"
  interrupt. The job of the NVIC is to prioritize these interrupts,
  remember which ones still need to be processed, and then cause the
  processor to run the relevant interrupt handler code.
]))

== #tr((
  en: [Interrupt Priorities],
))

#tr((
en: [
  The NVIC has a settable "priority" for each interrupt. Depending on its
  configuration, the NVIC can ensure the current interrupt is fully
  processed before a new one is executed, or it can "preempt" the
  processor in the middle of one interrupt in order to handle another
  that's higher priority.
]))

#tr((
en: [
  Preemption allows processors to respond very quickly to critical events.
  For example, a robot controller might use low-priority interrupts to
  manage sending status information to the operator, but also take a
  high-priority interrupt when a sensor detects an imminent collision so
  that it can immediately stop moving the motors. You wouldn't want the
  robot to wait until it had finished sending a data packet to get around
  to stopping!
]))

#tr((
en: [
  If an equal-priority or lower-priority interrupt occurs during an ISR,
  it will be "pended": the NVIC will remember the new interrupt and run
  its ISR sometime after the current ISR completes. When an ISR function
  returns the NVIC looks to see if, while the ISR was running, other
  interrupts have happened that need to be handled. If so, the NVIC checks
  the interrupt table and calls the highest-priority ISR vectored there.
  Otherwise, the CPU returns to the running program.
]))

#tr((
en: [
  Note that if interrupts are disabled entirely, all incoming interrupts
  will be pended. Pending interrupts will be handled once interrupts are
  enabled again.w
]))

#let ln_cortex_m_nvic = link("https://docs.rs/cortex-m/latest/cortex_m/peripheral/struct.NVIC.html")[`cortex-m`]
#let ln_rtic = link("https://rtic.rs/")[RTIC]
#tr((
en: [
  In embedded Rust, we can program the NVIC using the #ln_cortex_m_nvic
  crate, which provides methods to enable and disable (called `unmask` and
  `mask`) interrupts, set interrupt priorities, and trigger interrupts
  from software. Frameworks such as #ln_rtic can
  handle NVIC configuration for you, taking advantage of the NVIC's
  flexibility to provide convenient resource sharing and task management.
]))

#let url_arm_nvic = "https://developer.arm.com/documentation/ddi0337/e/Nested-Vectored-Interrupt-Controller/About-the-NVIC"
#tr((
en: [
  You can read more information about the NVIC in
  #link(url_arm_nvic)[Arm's documentation].
]))

== #tr((
  en: [The vector table],
))

#tr((
en: [
  When describing the NVIC, I said it could "cause the processor to run
  the relevant interrupt handler code". But how does that actually work?
]))

#let url_ddi0403 = "https://developer.arm.com/documentation/ddi0403/latest"
#tr((
en: [
  First, we need some way for the processor to know which code to run for
  each interrupt. On Cortex-M processors, this involves a part of memory
  called the vector table. It is typically located at the very start of
  the flash memory that contains our code, which is reprogrammed every
  time we upload new code to our processor, and contains a list of
  addresses -- the locations in memory of every interrupt function. The
  specific layout of the start of memory is defined by Arm in the
  #link(url_ddi0403)[Architecture Reference Manual];
  for our purposes the important part is that bytes 64 through to 256
  contain the addresses of all 48 interrupt handlers for the nRF processor
  we use, four bytes per address. Each interrupt has a number, from 0 to
  \47. For example, `TIMER0` is interrupt number 8, and so bytes 96 to 100
  contain the four-byte address of its interrupt handler. When the NVIC
  tells the processor to handle interrupt number 8, the CPU reads the
  address stored in those bytes and jumps execution to it.
]))

#let ln_rt = link("https://docs.rs/cortex-m-rt")[`cortex-m-rt`]
#tr((
en: [
  How is this vector table generated in our code? We use the #ln_rt crate which handles
  this for us. It provides a default interrupt for every unused position
  (since every position must be filled) and allows our code to override
  this default whenever we want to specify our own interrupt handler. We
  do this using the `#[interrupt]` macro, which requires that our function
  be given a specific name related to the interrupt it handles. Then the
  `cortex-m-rt` crate uses its linker script to arrange for the address of
  that function to be placed in the right part of memory.
]))

#let url_book = "https://docs.rust-embedded.org/book/"
#tr((
en: [
  For more details on how these interrupt handlers are managed in Rust,
  see the Exceptions and Interrupts chapters in the
  #link(url_book)[Embedded Rust Book].
]))
