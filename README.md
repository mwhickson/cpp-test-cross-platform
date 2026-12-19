# cpp-test-cross-platform

A simple, cross-platform (Linux, Windows) C/C++ project template using Meson for Visual Studio Code.

## AI Disclaimer

Gemini set me up. All me from there on out (well, no "vibe coding" anyway)...

## Setup

```bash
sudo apt update
sudo apt install -y meson ninja-build pkg-config clang clangd clang-format lldb mingw-w64 wine64 libsdl3-dev libwxgtk3.2-dev
```

### VS Code Settings 

`.vscode/settings.json`

```json
{
  "C_Cpp.intelliSenseEngine": "disabled",
  "clangd.arguments": [
    "--compile-commands-dir=build-linux",
    "--background-index",
    "--header-insertion=iwyu"
  ]
}
```

### Meson

`cross/win64.ini`

```ini
[binaries]
c = 'x86_64-w64-mingw32-gcc'
cpp = 'x86_64-w64-mingw32-g++'
ar = 'x86_64-w64-mingw32-ar'
strip = 'x86_64-w64-mingw32-strip'
windres = 'x86_64-w64-mingw32-windres'

[host_machine]
system = 'windows'
cpu_family = 'x86_64'
cpu = 'x86_64'
endian = 'little'
```

## Proof of Life

```bash
mkdir -p ~/tmp/cpptest && cd ~/tmp/cpptest
cat << 'EOF' > main.c
#include <stdio.h>
int main(void) { puts("hello from both worlds"); return 0; }
EOF
cat << 'EOF' > meson.build
project('smoke', 'c', default_options: ['c_std=c11', 'warning_level=3'])
executable('smoke', 'main.c')
EOF

meson setup build-linux && meson compile -C build-linux && ./build-linux/smoke
meson setup build-win64 --cross-file ~/.config/meson/cross/win64.ini && meson compile -C build-win64 && wine64 ./build-win64/smoke.exe
```

## Ongoing Compilation

```bash
meson compile -C build-linux
meson compile -C build-win64
```
