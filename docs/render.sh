#!/usr/bin/env bash
# Redraw docs/images from the STL files. Needs OpenSCAD and ImageMagick 7.
set -euo pipefail
cd "$(dirname "$0")"; mkdir -p images
shot() {  # name, camera, explode
    openscad -q -o "images/$1.png" --imgsize=2400,1800 --colorscheme=Tomorrow \
        --projection=p --camera="$2" -D "X=$3" render.scad
    magick "images/$1.png" -fuzz 2% -trim +repage -bordercolor '#f8f8f8' -border 60 \
        -resize 1200x "images/$1.png"
}
shot hero      0,0,10,38,0,22,520  0 &
shot front     0,0,10,0,0,0,520    0 &
shot controls  0,-50,14,68,0,8,260 0 &
shot exploded  0,0,45,58,0,28,700  28 &
wait
