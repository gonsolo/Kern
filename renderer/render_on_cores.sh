#!/bin/sh
# Renders the Cornell box on simulated cores in parallel; core k renders rows k, k + CORES, …
# Usage: render_on_cores.sh SIZE SAMPLES CORES OUTPUT.ppm
set -eu
cd "$(dirname "$0")/.."
size=$1 samples=$2 cores=$3 output=$4
mkdir -p build/cores
build/kern build renderer/cornell_strip.kern --root . --target riscv32 --float32 -o build/cores/strip
build/kern build hardware/core_simulator.kern --root . -o build/cores/simulator-generator
(cd build/cores && ./simulator-generator && clang -O3 -march=native -w -o simulator core_simulator.ll)
seq 0 $((cores - 1)) | xargs -P "$cores" -I{} sh -c \
    "build/cores/simulator build/cores/strip.bin $size $samples {} $cores > build/cores/strip-{}.txt 2> build/cores/strip-{}.log"
build/kern build renderer/join_strips.kern --root . -o build/cores/join
build/cores/join "$size" "$cores" build/cores/strip- "$output"
cat build/cores/strip-*.log | awk '{ instructions += $1; cycles += $3 } END { print instructions " instructions, " cycles " cycles on all cores" }'
