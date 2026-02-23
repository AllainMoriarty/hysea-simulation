#!/bin/bash
set -e

for f in hysea_initial/initial_surface_*.nc; do
    # Robustly extract the numeric ID from filename
    base=$(basename "$f" .nc)
    id="${base##*_}"

    out_dir="output_${id}"
    input_txt="scenarios/tmp_${id}.txt"

    mkdir -p "$out_dir"

    # Write the input .txt file for this scenario
    # Mirror the format of Mediterranean/mediterranean.txt in the repo
    cat > "$input_txt" <<EOF
bathymetry.nc
$f
14400
60
0.025
$out_dir

EOF

    echo "Running scenario $id..."
    "$HYSEA_BIN/TsunamiHySEA" "$input_txt"
    echo "Done: $out_dir"
done