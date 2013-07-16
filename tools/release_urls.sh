#!/bin/sh

SNAPSHOT_URL=http://btrp.inria.fr/apidocs/snapshots/btrplace/solver/
RELEASE_URL=http://btrp.inria.fr/apidocs/releases/btrplace/solver/last/

for i in $*; do
    echo "Checking $i"
    sed -i '' 's%${SNAPSHOT_URL}%${RELEASE_URL}%' $i
done