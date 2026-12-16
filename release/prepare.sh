#!/usr/bin/env bash
set -euo pipefail
# Run from a fresh checkout. Never patch an existing local kernel tree.
rev=f914d0b2461384fb80680ca7ebc8ec54df0a28a1
if [[ ! -f source.tar.gz ]]; then
  curl -fL --retry 3 "https://codeload.github.com/PixelOS-Devices/android_kernel_xiaomi_sm8250/tar.gz/$rev" -o source.tar.gz
fi
sha256sum -c release/upstream.sha256
mkdir src
tar -xzf source.tar.gz --strip-components=1 -C src
patch -d src -p1 < 02.patch
patch -d src -p1 < embed-config.patch
sha256sum -c release/patched.sha256
printf '%s\n' '-gf914d0b24613' > src/.scmversion
cp proper/.config src/alioth-ds.config
