#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p .staging
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cmp test-kit/kernel test-kit/verify/kernel
cmp test-kit/kernel out/arch/arm64/boot/Image
cmp test-kit/kernel.config proper/.config
(cd test-kit && sha256sum -c test.sha256)
python3 check-rebuilt.py
cp test-kit/kernel "$work/Image"
cp test-kit/{kernel.config,gspca_main.ko,rmnet_perf.ko,rmnet_shs.ko,init.alioth-ds.rc} LICENSE "$work/"
chmod 644 "$work"/*
tar --sort=name --owner=0 --group=0 --mtime=@0 -C "$work" -czf .staging/alioth-ds-v0.1.0-arm64.tar.gz Image LICENSE kernel.config gspca_main.ko rmnet_perf.ko rmnet_shs.ko init.alioth-ds.rc
