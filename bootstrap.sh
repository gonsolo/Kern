#!/bin/sh
# Builds the Kern compiler from the seed in bootstrap/kern.ll, then from its own sources twice,
# and checks that the last two builds generate the same LLVM IR.
# With --update-seed, the result replaces bootstrap/kern.ll.
set -eu
cd "$(dirname "$0")"
mkdir -p build
clang -O1 -w -o build/kern-seed bootstrap/kern.ll runtime/runtime.c
build/kern-seed build compiler/main.kern --root . -o build/kern-stage1
build/kern-stage1 build compiler/main.kern --root . -o build/kern-stage2
build/kern-stage2 build compiler/main.kern --root . -o build/kern
if ! cmp -s build/kern-stage2.ll build/kern.ll; then
    echo "bootstrap: stage 2 and stage 3 differ" >&2
    exit 1
fi
if [ "${1:-}" = "--update-seed" ]; then
    cp build/kern.ll bootstrap/kern.ll
    echo "bootstrap: seed updated"
fi
echo "bootstrap: build/kern is ready"
