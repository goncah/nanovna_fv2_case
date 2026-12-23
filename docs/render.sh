#!/usr/bin/env bash
# Redraw docs/images from the STL files. Needs OpenSCAD and ImageMagick 7.
set -euo pipefail
cd "$(dirname "$0")"; mkdir -p images
shot() {  # name, camera, explode, bezel, stylus pulled out
    openscad -q -o "images/$1.png" --imgsize=2400,1800 --colorscheme=Tomorrow \
        --projection=p --camera="$2" -D "X=$3" -D "BEZEL=${4:-true}" -D "PULL=${5:-0}" render.scad
    magick "images/$1.png" -fuzz 2% -trim +repage -bordercolor '#f8f8f8' -border 60 \
        -resize 1200x "images/$1.png"
}
shot hero      0,28,10,42,0,24,600   0 &
shot front     0,28,10,0,0,0,600     0 &
shot controls  0,-50,14,68,0,8,260   0 &
shot sockets   0,95,12,62,0,156,330  0 &
shot inside    0,88,10,32,0,18,330   0 false &
shot stylus    62,50,10,40,0,-24,400 0 true 38 &
shot exploded  0,20,45,58,0,28,800   28 &
wait
