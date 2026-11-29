#!/bin/sh
# Starts 24 simulated GPU devices, each a process with its memory in /dev/shm/kern-gpu-K, then runs
# the optimisation through the drivers. Usage: optimize_on_gpus.sh SIZE SAMPLES STEPS
set -eu
cd "$(dirname "$0")/.."
d=build/on_gpus
mkdir -p $d
build/kern build hardware/device_simulator.kern --root . -o $d/device-generator
(cd $d && ./device-generator && clang -O3 -march=native -w -o device device_simulator.ll)
for program in device_render device_gradient; do
    build/kern build renderer/$program.kern --root . --target riscv32 --float32 -o $d/$program
done
build/kern build renderer/optimize_on_gpus.kern --root . --float32 -o $d/optimize
for k in $(seq 0 23); do
    rm -f /dev/shm/kern-gpu-$k
    $d/device /dev/shm/kern-gpu-$k > $d/device-$k.log 2>&1 &
done
sleep 1
status=0
$d/optimize "$@" || status=$?
wait
rm -f /dev/shm/kern-gpu-*
exit $status
