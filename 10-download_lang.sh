#!/bin/sh

LANG=$1
SCRIPT=$2 # e.g. Latn
SRCDIR=/disk/garabik/hplt/${LANG}/src
mkdir -p $SRCDIR/map || true
mkdir -p $SRCDIR/data || true

MAPFILE=$SRCDIR/map/${LANG}_${SCRIPT}.map

# the entries are numbered by the quality of the language (presumed), get the best first
sort_map () {
  cat "$1" |sort -r -n -t / -k 7 > "$1".sorted
}

[ ! -s "$MAPFILE" ] &&  wget --no-clobber -4 -i https://data.hplt-project.org/three/sorted/${LANG}_${SCRIPT}.map -O "$MAPFILE"

if [ ! -s "$MAPFILE" ]; then
  echo "No map file for ${LANG} ${SCRIPT} at https://data.hplt-project.org/three/sorted/${LANG}_${SCRIPT}.map"
  exit 1
fi

sort_map "$MAPFILE"

./10a_download_data.py "$MAPFILE".sorted "$SRCDIR/data"

