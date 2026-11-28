#import "../../config.typ": *

#h1((en: [macOS]),
  offset: whole
)
<install-macos>

#let ln_brew = link("http://brew.sh/")[Homebrew]
All the tools can be installed using #ln_brew:

```console
$ # GDB debugger - The version in brew is built for all architectures including all of the ARM embedded cores
$ brew install gdb

$ # Minicom
$ brew install minicom

$ # lsusb lists USB ports
$ brew install lsusb
```

That's all! Go to the #link(<verify-installation>)[next section].
