#import "../../../config.typ": *

#h1((en: [General troubleshooting]))
<general-troubleshooting>

= #tr((
  en: [`cargo-embed` problems],
))

Most `cargo-embed` problems are related to not having installed the
`udev` rules properly on Linux, so make sure you got that right.

#let url_issues = "https://github.com/rust-embedded/discovery-mb2/issues"
#let url_matrix = "https://matrix.to/#/#rust-embedded:matrix.org"
#let url_matrix_probe_rs = "https://matrix.to/#/#probe-rs:matrix.org"
If you are stuck, you can open an issue in the
#link(url_issues)[`discovery` issue tracker] or visit the
#link(url_matrix)[Rust Embedded matrix channel] or the
#link(url_matrix_probe_rs)[probe-rs matrix channel]
and ask for help there.

= #tr((
  en: [Cargo problems],
))

== #tr((
  en: ["can't find crate for `core`"],
))

_Symptoms_:

```
   Compiling volatile-register v0.1.2
   Compiling rlibc v1.0.0
   Compiling r0 v0.1.0
error[E0463]: can't find crate for `core`

error: aborting due to previous error

error[E0463]: can't find crate for `core`

error: aborting due to previous error

error[E0463]: can't find crate for `core`

error: aborting due to previous error

Build failed, waiting for other jobs to finish...
Build failed, waiting for other jobs to finish...
error: Could not compile `r0`.

To learn more, run the command again with --verbose.
```

_Cause_:

You forgot to install the proper target for your microcontroller
`thumbv7em-none-eabihf`.

_Fix_:

Install the proper target.

```console
$ rustup target add thumbv7em-none-eabihf
```

== #tr((
  en: [Unable to flash the device: `No loadable segments were found in the ELF file`],
))

_Symptoms_:

```console
> cargo embed
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 0.04s
      Config default
      Target /home/user/embedded/target/thumbv7em-none-eabihf/debug/examples/init
 WARN probe_rs::flashing::loader: No loadable segments were found in the ELF file.
       Error No loadable segments were found in the ELF file.
```

_Cause_:

Cargo needs to know how to build and link the program to the
requirements of the target device. You therefore need to set the correct
parameters in the `.cargo/config.toml` file.

_Fix_:

Add a `.cargo/config.toml` file with the correct parameters:

#insert-code(read("../../05-meet-your-software/.cargo/config.toml"), lang: "toml")

See
#link(<meet-software-embedded-setup>)[Embedded Setup]
for further details.
