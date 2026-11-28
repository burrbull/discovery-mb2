#import "../../config.typ": *

#h1((en: [macOS]),
  offset: whole
)
<install-macos>

All the tools can be installed using #link("http://brew.sh/")[Homebrew]:

```console
$ # GDB debugger - The version in brew is built for all architectures including all of the ARM embedded cores
$ brew install gdb

$ # Minicom
$ brew install minicom

$ # lsusb lists USB ports
$ brew install lsusb
```

That's all! Go to the #link(<verify-installation>)[next section].
