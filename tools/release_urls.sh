#!/bin/sh
#A simple script to substitute URLs related to the snapshot apidoc
#to the released apidoc

SNAPSHOT_URL=http://btrp.inria.fr/apidocs/snapshots/btrplace/solver/
RELEASE_URL=http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/

for i in $*; do
    echo "Checking $i"
    sed -i '' 's%${SNAPSHOT_URL}%${RELEASE_URL}%' $i
done