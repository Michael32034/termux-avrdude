# Arduino with Termux tutorial

## Compiling `.ino`

By default, a utility called arduino-cli is used for compilation, but it does not work
in normal Termux, but this can be fixed by creating an alias with the following command:

```bash
alias arduino-cli='PROOT_L2S_DIR="$HOME/proot-l2s" proot -0 --link2symlink -b "$PREFIX/etc/resolv.conf:/etc/resolv.conf" -b "$PREFIX/etc/tls:/etc/ssl" arduino-cli'
```

Good practice would be to put this in your .bashrc/.zshrc or other file.

You also need to perform the following steps for alias to work properly:

### Installing

```bash
pkg install proot
```

Installing arduino-cli:

```bash
curl -fsSL https://raw.githubusercontent.com/arduino/arduino-cli/master/install.sh | BINDIR=~/.local/bin sh
```

Updating arduino-cli index:

```bash
arduino-cli core update-index
```

For compiling to arduino nano first install avr compiler:

```bash
arduino-cli core install arduino:arv
```

After writing ino file compile it with next command:

```bash
arduino-cli compile \
        --fqbn arduino:avr:nano \
        --build-path build \
        --output-dir output \
        YourFile.ino
```

Compiled hex file will be located in `build/Starter.ino.hex`.
