#!/bin/sh

set -e

LANG=$1 # e.g. ces

# test if nonempty
#
if [ -z "$LANG" ]; then
   echo "Usage: $0 LANG"
   exit 1
fi


output=/bigdisk/garabik/hplt/$LANG/working/deduplicated.xz

#pv /disk/garabik/hplt/ces/src/data/*zst 
pv /bigdisk/garabik/hplt/$LANG/working/shuffled.xz | \
    xzcat | \
    head -300000 | \
    ./20a-parse-jsonl.py | \
    onion -s -n 7 -t 0.5 | \
    ./simple-retokenize.py | \
    xz -1 -c > $output.tmp

mv -v $output.tmp $output


