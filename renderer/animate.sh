#!/bin/sh
# Animation of the optimisation: the target on top, the current walls below, one frame every
# 4 steps. Needs ImageMagick. Writes build/animation/optimization.gif.
set -eu
cd "$(dirname "$0")/.."
build/kern build renderer/optimize_wall.kern --root . -o build/optimize_wall
mkdir -p build/animation
cd build/animation
rm -rf frames labelled
../optimize_wall 16 0.99 200 4
mkdir labelled
magick frames/target.ppm -scale 200% -gravity north -background black -splice 0x24 \
    -fill white -pointsize 18 -annotate +0+3 "target: left wall blue" target.png
for frame in frames/step_*.ppm; do
    step=$(basename "$frame" .ppm | sed 's/step_0*//; s/^$/0/')
    magick "$frame" -scale 200% -gravity north -background black -splice 0x24 \
        -fill white -pointsize 18 -annotate +0+3 "after $step steps" current.png
    magick target.png current.png -append "labelled/$(basename "$frame" .ppm).png"
done
# Hold the last frame for two seconds.
last=$(ls labelled/*.png | tail -1)
magick -delay 12 -loop 0 labelled/step_*.png -delay 200 "$last" optimization.gif
echo "wrote build/animation/optimization.gif"
