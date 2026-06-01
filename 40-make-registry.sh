#!/bin/sh

set -e

VERSION=v01

# corpus id, e.g. de_gsd-ud-2.17-251125-lusus
IDENT=$1

if [ -z "$IDENT" ]; then
    echo '$1 is the corpus identification'
    exit 1
fi

# 3-letter iso639
LANG=$2

if [ -z "$LANG" ]; then
    echo '$2 is 3-letter lang'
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

DESCR='???'
# if lusus in IDENT, assign lusus to DESCR
if echo $IDENT | grep -q lusus; then
    DESCR="(1.2M)"
fi

if echo $IDENT | grep -q minus; then
    DESCR="(120M)"
fi



regdir=/data/scratch/coudregistry
mkdir -p $regdir || true
REGNAME=$regdir/$CORPNAME

input=/bigdisk/garabik/hplt/$LANG/working/conllu-$IDENT.xz

ls -lh $input >/dev/stderr

cat coud_registry_TEMPLATE | sed -e "s/@LANGNAME@/$LANGNAME/g;s/@CORPNAME@/$CORPNAME/g;s/@DESCR@/$DESCR/g" > $REGNAME



