# cpp-test-cross-platform

A simple, cross-platform (Linux, Windows) C/C++ project template using Meson for Visual Studio Code.

## AI Disclaimer

Gemini set me up. All me from there on out (well, no "vibe coding" anyway)...

Copilot joined the party for some clean-up and guidance...

I'm trying to avoid vibe coding for the project, but it's not an anti-AI or "pure" attempt at a template... I don't know enough, or have strong enough opinions, at this point for that to be the case.

## Setup

```bash
sudo apt update
sudo apt install -y meson ninja-build pkg-config clang clangd clang-format lldb mingw-w64 wine64 libsdl3-dev libwxgtk3.2-dev
```

### VS Code Settings 

`.vscode/settings.json`

```json
{
  "mesonbuild.configureOnOpen": true,
  "clangd.arguments": [
    "--compile-commands-dir=builddir",
    "--background-index",
    "--header-insertion=iwyu"
  ]
}
```

### Meson

Create [cross/win64.ini](cross/win64.ini):

```ini
[binaries]
c = 'x86_64-w64-mingw32-gcc'
cpp = 'x86_64-w64-mingw32-g++'
ar = 'x86_64-w64-mingw32-ar'
strip = 'x86_64-w64-mingw32-strip'
windres = 'x86_64-w64-mingw32-windres'
exe_wrapper = 'wine64'

[properties]
needs_exe_wrapper = true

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
project(
  'smoke',
  'c',
  version: '0.1.0',
  license: 'MIT',
  default_options: ['c_std=c11', 'warning_level=3'],
)
smoke = executable('smoke', 'main.c')
test('smoke', smoke)
EOF

mkdir -p cross
cat << 'EOF' > cross/win64.ini
[binaries]
c = 'x86_64-w64-mingw32-gcc'
cpp = 'x86_64-w64-mingw32-g++'
ar = 'x86_64-w64-mingw32-ar'
strip = 'x86_64-w64-mingw32-strip'
windres = 'x86_64-w64-mingw32-windres'
exe_wrapper = 'wine64'

[properties]
needs_exe_wrapper = true

[host_machine]
system = 'windows'
cpu_family = 'x86_64'
cpu = 'x86_64'
endian = 'little'
EOF

meson setup builddir && meson compile -C builddir && meson test -C builddir
meson setup build-win64 --cross-file cross/win64.ini && meson compile -C build-win64 && meson test -C build-win64
```

## Ongoing Compilation

```bash
./build.sh
```
