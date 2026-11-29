#!/bin/sh
# Builds the simulator and the device programs, then runs the optimisation on 24 simulated cores.
# Usage: optimize_on_cores.sh SIZE SAMPLES STEPS
set -eu
cd "$(dirname "$0")/.."
d=build/on_cores
mkdir -p $d
build/kern build hardware/core_simulator.kern --root . -o $d/simulator-generator
(cd $d && ./simulator-generator && clang -O3 -march=native -w -o simulator core_simulator.ll)
for program in device_render device_gradient; do
    build/kern build renderer/$program.kern --root . --target riscv32 --float32 -o $d/$program
done
build/kern build renderer/optimize_on_cores.kern --root . --float32 -o $d/optimize
$d/optimize "$@"
