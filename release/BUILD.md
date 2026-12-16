# Building the alioth kernel

The release was compiled on ARM64 Debian in Termux proot with Clang and LLD 19.1.7. Use a matching ARM64 environment with LLVM tools on PATH, GNU make, aarch64-linux-gnu binutils, bc, flex, bison, Perl, Python 3, OpenSSL and libelf development headers. The local wrapper is preserved in the project as `make-ds`.

Start from the directory containing the extracted `src/` from the linux-alioth release archive. Alternatively, in a clean checkout of the alioth-ds repository, run `bash release/prepare.sh` first. It verifies the upstream archive and both changed files, sets the original SCM suffix and copies the build configuration. The reference patch 01.patch is intentionally unused.

```bash
mkdir -p out
cp src/alioth-ds.config out/.config
make -C src O="$PWD/out" ARCH=arm64 LLVM=1 LLVM_IAS=1 \
  CROSS_COMPILE=aarch64-linux-gnu- -j3 Image modules
cmp src/alioth-ds.config out/.config
cat out/include/config/kernel.release
for module in out/techpack/data/drivers/rmnet/*/*.ko out/drivers/media/usb/gspca/gspca_main.ko; do
  llvm-strip --strip-debug "$module" -o "$(basename "$module")"
done
```

The kernel is written to `out/arch/arm64/boot/Image`. Local tool versions, timestamps and build counters can change binary hashes. A new build needs independent device testing.
