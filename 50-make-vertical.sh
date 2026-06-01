#!/bin/sh

set -e

VERSION=v01

# corpus id, e.g. de_gsd-ud-2.17-251125-lusus
IDENT=$1

if [ -z "$IDENT" ]; then
    echo '$1 is the corpus identification'
    exit 1
fi

LANG=$2
if [ -z "$LANG" ]; then
    echo '$3 is a 3 letter language code'
    exit 1
fi

# language name in English
LANGNAME=$3
if [ -z "$LANGNAME" ]; then
    echo '$3 is a language name'
    exit 1
fi

LANGNAMELC=$(echo $LANGNAME | tr '[:upper:]' '[:lower:]' | tr -d ' ')

CORPNAME=$(echo coud_${LANGNAMELC}_${IDENT}_${VERSION} | tr .- __)


input=/bigdisk/garabik/hplt/${LANG}/working/conllu-${IDENT}.xz
if [ ! -s $input ]; then
    echo $input does not exist or empty > /dev/stderr
    exit 1
fi

output=/bigdisk/garabik/hplt/${LANG}/working/${CORPNAME}.ver.xz


pv $input \
    | xzcat \
    | ./conllup2vert.py \
    | xz -9 \
    > $output.tmp

mv -v $output.tmp $output

