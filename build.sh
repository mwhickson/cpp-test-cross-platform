#!/usr/bin/env bash
set -euo pipefail

if [[ ! -f build-linux/meson-private/coredata.dat ]]; then
  meson setup build-linux
else
  meson setup --reconfigure build-linux
fi

if [[ ! -f build-win64/meson-private/coredata.dat ]]; then
  meson setup build-win64 --cross-file cross/win64.ini
else
  meson setup --reconfigure build-win64 --cross-file cross/win64.ini
fi

meson compile -C build-linux
meson compile -C build-win64

meson test -C build-linux
meson test -C build-win64
