# Alioth DS

**DroidSpaces kernel for the POCO F3** · PixelOS Android 17 · ARM64

[Download v0.1.0](https://github.com/x0rizon/alioth-ds/releases/tag/v0.1.0) · [Release workflow](https://github.com/x0rizon/alioth-ds/actions/workflows/release.yml) · [Build guide](release/BUILD.md)

Alioth DS adds Linux container support to the PixelOS kernel for `alioth`. The maintainer confirmed that the device booted with this kernel. This preview documents one successful boot. DroidSpaces container startup, mobile data, Wi-Fi, charging and long-term stability still need separate testing.

| Tested setup | Value |
| --- | --- |
| Device | Xiaomi POCO F3 (`alioth`) |
| ROM | PixelOS Android 17, incremental `1794471770` |
| Kernel | `4.19.325-cip136-st20-perf-gf914d0b24613` |
| Compiler | Debian Clang and LLD 19.1.7 |
| Original test environment | Slot B, Magisk ramdisk with two rebuilt rmnet modules |

## What changed

- Enabled user, PID, IPC, UTS and network namespaces, cgroup freezer, SysV IPC, POSIX message queues, seccomp filters, veth and OverlayFS. See the [effective configuration](proper/.config).
- Applied the [DroidSpaces cgroup compatibility patch](02.patch) to restore prefixed control-file links.
- Changed [kernel configuration embedding](embed-config.patch) to include the active build configuration.

## Downloads and verification

Download the two archives and `SHA256SUMS` from the release, then run the following in the download directory.

```sh
sha256sum -c SHA256SUMS
tar -tzf alioth-ds-v0.1.0-arm64.tar.gz
```

| File | Contents |
| --- | --- |
| `alioth-ds-v0.1.0-arm64.tar.gz` | Raw ARM64 Image, kernel.config, rmnet_perf, rmnet_shs, gspca_main, init fragment and license |
| `linux-alioth-v0.1.0.tar.gz` | Patched kernel tree, exact build configuration and build instructions |
| GitHub-generated source archives | Project scripts, patches and configuration only |

**Do not flash the archive or raw Image to a boot partition.** These are developer files. Integration requires a compatible device-specific boot image and matching modules. Only rmnet_perf and rmnet_shs were added to the test ramdisk. There is no universal installer.

Before testing, keep a verified backup of your own boot image and a working recovery method on another device. Check the ROM build and active slot independently. A different ROM, OTA or kernel module set can cause a boot loop or loss of connectivity. Never use another phone’s backup.

## Development

Follow the [build guide](release/BUILD.md) to compile from source. The upstream base is [PixelOS-Devices/android_kernel_xiaomi_sm8250 at f914d0b](https://github.com/PixelOS-Devices/android_kernel_xiaomi_sm8250/tree/f914d0b2461384fb80680ca7ebc8ec54df0a28a1). The patches originate from [ravindu644/Droidspaces-OSS](https://github.com/ravindu644/Droidspaces-OSS). The first patch is retained for reference because the tested xt_qtaguid.c matches upstream.

GitHub Actions verifies the locally tested binary against a pinned digest, checks the embedded configuration and module versions, assembles the matching source tree and publishes the release with SHA-256 checksums. It does not rebuild the tested binary.

The [original Termux notes](GUIDE.md), packaging scripts and Windows recovery helpers are tied to the maintainer’s private backup and original slot. They are retained for reference only. Boot images, ramdisks and recovery backups remain private.

## License

The Linux kernel is provided under [GPL-2.0-only](LICENSE) with the Linux syscall exception. See COPYING and LICENSES in the full kernel archive for individual file terms. Credit goes to the Linux, PixelOS and DroidSpaces contributors.
