POCO F3 alioth / PixelOS incremental 1794471770 / boot_b only

Before changing the kernel
1. Copy the whole ZIP to a trusted Windows PC. Right click and Extract All.
2. Run CHECK.cmd. Confirm the SHA256 matches the one in your chat.
3. Test the USB connection while the phone still works. Shut down. Hold
   Volume Down + Power until FASTBOOT appears. Connect with a USB data cable.
   Run CHECK.cmd and type TEST. Confirm alioth and slot b. Hold Power to restart.
   If missing, check Device Manager for Android Bootloader Interface and
   install the correct OEM USB driver. Do not flash until detection works.

Only if the new boot_b kernel causes a bootloop
1. Hold Volume Down + Power to enter FASTBOOT. Connect to the tested PC.
2. Run RESTORE-BOOT-B.cmd. Check the output. Type RESTORE boot_b only if
   this is the same installation, no OTA or other changes, boot_b only.
3. On success hold Power to restart. If a check fails or the slot changed,
   stop. Do not erase, relock, switch slots or flash any other partition.

This is the original Magisk-patched boot image, not a factory image.
It cannot recover lost files, other partitions or a phone without fastboot.
Keep private. Replace after an OTA. Tools from Google Android Platform Tools
https://developer.android.com/tools/releases/platform-tools
