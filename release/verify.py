"""Check the exact boot-tested payload before publishing."""
import hashlib
from pathlib import Path
import tarfile
import zlib

expected = {"Image", "LICENSE", "kernel.config", "gspca_main.ko", "rmnet_perf.ko",
            "rmnet_shs.ko", "init.alioth-ds.rc"}
with tarfile.open("alioth-ds-v0.1.0-arm64.tar.gz") as archive:
    assert sorted(archive.getnames()) == sorted(expected)
    assert all(member.isfile() for member in archive)
    files = {name: archive.extractfile(name).read() for name in expected}

image = files["Image"]
assert hashlib.sha256(image).hexdigest() == "9716bce0e3aff530f91513c60e73fab7e204a63e95c11dba6bf853158ef14c31"
assert image[56:60] == b"ARM\x64"
config = zlib.decompress(image[image.index(b"IKCFG_ST\x1f\x8b") + 8:], 31)
assert config == files["kernel.config"] == Path("proper/.config").read_bytes()
assert files["LICENSE"] == Path("LICENSE").read_bytes()
assert files["init.alioth-ds.rc"] == Path("rejected-stock-config/init.alioth-ds.rc").read_bytes()
for name, data in files.items():
    if name.endswith(".ko"):
        assert data[:4] == b"\x7fELF" and data[18:20] == b"\xb7\x00"
        assert b"vermagic=4.19.325-cip136-st20-perf-gf914d0b24613 " in data
print("Verified Image, embedded configuration, modules, license and init fragment")
