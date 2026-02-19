#!/bin/bash

for f in hysea_initial/initial_surface_*.nc
do
    id=$(basename $f .nc | grep -o '[0-9]\+')

    sed "s|INITIAL_CONDITION = .*|INITIAL_CONDITION = $f|" config/hysea.cfg \
    | sed "s|OUTPUT_DIRECTORY = .*|OUTPUT_DIRECTORY = output_$id|" \
    > config/tmp.cfg

    echo "Running scenario $id"
    $HYSEA_BIN/hysea config/tmp.cfg
done
