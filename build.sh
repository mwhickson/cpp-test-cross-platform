#!/usr/bin/env bash
set -euo pipefail

if [[ ! -f builddir/meson-private/coredata.dat ]]; then
  meson setup builddir
else
  meson setup --reconfigure builddir
fi

if [[ ! -f build-win64/meson-private/coredata.dat ]]; then
  meson setup build-win64 --cross-file cross/win64.ini
else
  meson setup --reconfigure build-win64 --cross-file cross/win64.ini
fi

meson compile -C builddir
meson compile -C build-win64

meson test -C builddir
meson test -C build-win64
