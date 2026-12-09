#!/usr/bin/env bash
set -euo pipefail
target=${1:?Pass a writable directory inside the MooseFS client mount}
fstype=$(findmnt -T "$target" -no FSTYPE)
case "$fstype" in fuse.mfs|fuse.moosefs) ;; *) echo "Expected a MooseFS mount, found $fstype" >&2; exit 1;; esac
work=$(mktemp -d "$target/moosefs-check.XXXXXX")
mfssetsclass 2CP "$work"
dd if=/dev/urandom of="$work/probe.bin" bs=1M count=80 conv=fsync status=none
sha256sum "$work/probe.bin"
mfsfileinfo "$work/probe.bin"
printf 'Inspect placement and retain this test file: %s\n' "$work/probe.bin"
