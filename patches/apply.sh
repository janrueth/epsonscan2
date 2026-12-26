#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LC_ALL=C

for patch in ./*.patch
do
    echo "Patching $patch"
    patch --batch --forward --fuzz=0 \
        -d ../epsonscan2 -p1 < "$patch"
done
