#!/bin/sh

set -e

LANG=$1 # e.g. ces

# test if nonempty

if [ -z "$LANG" ]; then
    echo "Usage: $0 LANG"
    exit 1
fi


mkdir -p /bigdisk/garabik/hplt/$LANG/working || true
output=/bigdisk/garabik/hplt/$LANG/working/shuffled.xz

# todo sort -R namiesto shuf umozni zamiesat velke subory

ssh debianrg "cat /disk/garabik/hplt/$LANG/src/data/*zst" | \
    zstd -d | \
    pv -l | \
    head -1000000 | \
    shuf | \
    xz -v > $output.tmp
mv -v $output.tmp $output

