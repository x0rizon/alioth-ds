## POCO F3 · alioth · DroidSpaces

The maintainer confirmed a successful boot on PixelOS Android 17, incremental build `1794471770`. Kernel release `4.19.325-cip136-st20-perf-gf914d0b24613`. Full container operation, radio stability and other ROMs remain unverified.

- **alioth-ds-v0.1.0-arm64.tar.gz** contains the tested ARM64 Image, kernel configuration, three matching modules and the init fragment. Only the two rmnet modules were included in the test ramdisk.
- **linux-alioth-v0.1.0.tar.gz** contains the corresponding patched kernel source and build configuration.
- **SHA256SUMS** covers both archives.

This is a developer preview. Neither archive can be flashed directly. The original boot image, ramdisk and device backups are excluded. Read the [compatibility and recovery notes](https://github.com/x0rizon/alioth-ds/blob/v0.1.0/README.md) before use.
