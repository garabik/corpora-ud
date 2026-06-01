#!/bin/sh

set -e

rsync -v /data/scratch/coudregistry/coud_*v01 alica:/corpora/registry/

for vert in /bigdisk/garabik/hplt/*/working/*ver.xz; do
    echo $vert
    rsync -P -v $vert alica:/corpora/verticals/coud/
done


