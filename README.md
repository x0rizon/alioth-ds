# alioth-ds

Experimental DroidSpaces kernel work for a single POCO F3 running PixelOS build 1794471770, slot B. No boot test is documented. The scripts contain device-specific checks and some can write to the boot partition.

This repository preserves the scripts, kernel configuration, patches and [local workflow notes](GUIDE.md). The notes assume an existing Termux build workspace. A fresh clone lacks the local dependencies, extracted stock files, build output and private boot backup. The Windows recovery scripts also require the private image and platform tools.

- [Kernel source revision](https://github.com/PixelOS-Devices/android_kernel_xiaomi_sm8250/tree/f914d0b2461384fb80680ca7ebc8ec54df0a28a1) for the local src directory
- [DroidSpaces-OSS](https://github.com/ravindu644/Droidspaces-OSS) patches in 01.patch and 02.patch
- Original configuration in running.config, changes in ds.config and target configuration in proper/.config

Keep all boot images, ramdisks and recovery archives private.

To reproduce the changes to the kernel source, extract the linked revision into src and run these commands from the project root.

    patch -d src -p1 < 02.patch
    patch -d src -p1 < embed-config.patch

The second change embeds the active build configuration. The local xt_qtaguid.c matches the upstream archive, so 01.patch is included only for reference.
