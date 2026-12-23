## termux-avrdude

`termux-avrdude` is a wrapper over the original avrdude for compatibility with Termux and also
a project for collecting problems and their solutions regarding Android-arduino interaction as
well as tutorials

Most of the code was taken from [Vivek-Kumar-1907 termux-avrdude](https://github.com/Vivek-Kumar-1907/termux-avrdude). I express my gratitude.

### Installing

1. Install and configure [Termux:API](https://github.com/termux/termux-api)
   - Best to install from the Fdroid app store [here](https://f-droid.org/packages/com.termux.api)
   - Configure from the termux side:
     ```
     pkg install termux-api
     ```
2. ```
   pkg i git make clang ndk-sysroot
   ```
3. ```
   git clone https://github.com/Michael32034/termux-avrdude
   ```
4. ```
   make config
   ```
5. ```
   make install`
   ```

### Using

<!-- First, you need to compile or otherwise obtain a `.hex` file for download. You can use the -->
<!-- tutorial "". -->

```bash
termux-avrdude file.hex
```
