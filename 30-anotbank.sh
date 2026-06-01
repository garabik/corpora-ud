#!/bin/sh

set -e

LANG=$1 # e.g. ces
SIZE=$2

# e.g. de_gsd-ud-2.17-251125-lusus
IDENT=$3


# test if nonempty
#
if [ -z "$LANG" -o -z "$SIZE" -o -z "$IDENT" ]  ; then
   echo "Usage: $0 LANG SIZE IDENT"
   exit 1
fi


input=/bigdisk/garabik/hplt/$LANG/working/deduplicated.xz
output=/bigdisk/garabik/hplt/$LANG/working/conllu-$IDENT.xz


#pv /disk/garabik/hplt/ces/src/data/*zst 
pv $input | \
    xzcat | \
    ./30-anotbank.py $LANG $SIZE | \
    xz -1 -c > $output.tmp

mv -v $output.tmp $output


