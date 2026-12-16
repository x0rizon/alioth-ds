> **Historical notes for one phone only.** A successful boot was later reported by the maintainer. The commands below depend on a private backup, a specific slot and local files. See [README.md](README.md) for release information.

# POCO F3 (alioth) DroidSpaces experiment

Only for the installation captured here, incremental 1794471770, Android 17, November 12 2026, boot_b. The November 28 release label is unverified. Keep the original boot image private. No partition was changed during preparation.

## Build in Termux

    cd ~/alioth-ds
    sha256sum -c backup.sha256
    cat build.exit
    tail -20 build.log

"running" means the build started. Check pgrep -a -x make as Android can kill background jobs. Zero means success. If interrupted, ./build resumes the build. A nonzero result needs diagnosis from build.log. Keep plenty of free space and monitor heat. The build uses Debian proot, Clang 19, three jobs and the live kernel configuration plus ds.config. PixelOS used Android Clang 22.0.2. The compiler change and namespace changes can affect module compatibility.

    ./prepare-image

This only stages a candidate. It checks the original partition hash, hardware, slot, build, release, module version checksums, core options, image size and repacked kernel and ramdisk. Stop on any failure. No boot test is performed.

## Before any write

Confirm the bootloader is unlocked independently. Android properties here disagree with /proc/cmdline. Confirm no pending OTA or slot switch in the updater. Keep a verified copy of boot_b.original.img and backup.sha256 on another device. Have a tested way to restore boot_b from outside Android. Termux cannot run if Android fails to start. This phone has no separate recovery partition. If Termux on this phone is your only recovery option, stop here.

## Conditional installation from rooted Termux

Only after all checks above and a successful temporary boot test with the candidate on this device. A temporary fastboot boot requires an independent host and bootloader support. Verify mobile data, Wi-Fi, touch, charging, Magisk and DroidSpaces Requirements during testing. Return to the original boot before writing. Run from the specific candidate directory printed by prepare-image. Do not use another slot, an OTA image, a raw Image or a different build.

    bash ../install-checked

Read the script first. It writes only boot_b after an explicit typed confirmation, checks the readback and never reboots automatically. On any write or readback error stay in Android. Restore the original and verify before rebooting.

## Restore from rooted Termux while Android still runs

Only for the same installation, while still on slot B, with no pending update. From the same candidate directory run

    bash ../install-checked restore

If Android cannot boot, use your prearranged independent recovery method. With an unlocked bootloader and a separate fastboot host, verify the product and slot using fastboot getvar product and fastboot getvar current-slot. Only for alioth still on b with the same installation, verify the saved SHA-256 and use fastboot flash boot_b boot_b.original.img on the host. Check for success before fastboot reboot. Never erase data or relock.

After boot open DroidSpaces Settings → Requirements → Check Requirements. Use an older userspace such as Debian 12 for initial testing. No newer systemd backports have been added.
