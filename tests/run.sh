#!/bin/sh
# Compiler tests: compile and run programs, check proofs, check the bootstrap fixed point.
set -u
cd "$(dirname "$0")/.."
./bootstrap.sh > /dev/null || { echo "FAIL bootstrap"; exit 1; }
echo "ok   bootstrap"
kern=build/kern
work=$(mktemp -d)
failures=0
pass() { echo "ok   $1"; }
fail() { echo "FAIL $1"; failures=$((failures + 1)); }

for expected in tests/kern0/*.expected; do
    name=$(basename "$expected" .expected)
    if $kern build "tests/kern0/$name.kern" --root . -o "$work/$name" && "$work/$name" > "$work/$name.out" && cmp -s "$work/$name.out" "$expected"; then
        pass "run $name"
    else
        fail "run $name"
    fi
done

for file in tests/kern0/basics.kern tests/kern0/proofs.kern; do
    if $kern prove "$file" > /dev/null 2>&1; then pass "prove $file"; else fail "prove $file"; fi
done
if $kern prove tests/kern0/false_theorem.kern > /dev/null 2>&1; then
    fail "reject tests/kern0/false_theorem.kern"
else
    pass "reject tests/kern0/false_theorem.kern"
fi

if $kern build renderer/cornell.kern --root . -o "$work/cornell" && (cd "$work" && ./cornell 16 4 > /dev/null) && cmp -s "$work/cornell.ppm" tests/renderer/cornell-16x16-4.ppm; then
    pass "render cornell box"
else
    fail "render cornell box"
fi

# RV32: a program on the instruction-set model, and the renderer bit-identical to a float32 host build.
if $kern build hardware/simulate.kern --root . -o "$work/simulate" \
    && $kern build tests/kern0/riscv_hello.kern --root . --target riscv32 --float32 -o "$work/hello" \
    && [ "$("$work/simulate" "$work/hello.bin" 2>/dev/null)" = "hello from RV32: 385 55 192" ]; then
    pass "run on the RV32 model"
else
    fail "run on the RV32 model"
fi
if $kern build renderer/cornell_small.kern --root . --target riscv32 --float32 -o "$work/small-rv32" \
    && $kern build renderer/cornell_small.kern --root . --float32 -o "$work/small-host" \
    && "$work/simulate" "$work/small-rv32.bin" > "$work/small-rv32.ppm" 2>/dev/null \
    && "$work/small-host" > "$work/small-host.ppm" && cmp -s "$work/small-rv32.ppm" "$work/small-host.ppm"; then
    pass "render on the RV32 model, bit-identical to the host"
else
    fail "render on the RV32 model, bit-identical to the host"
fi

# Inverse rendering takes about two minutes; run it with --long.
if [ "${1:-}" = "--long" ]; then
    if $kern build renderer/optimize_wall.kern --root . -o "$work/optimize_wall" && (cd "$work" && ./optimize_wall 16 0.99 200 | tail -1 | grep -q PASS); then
        pass "recover the wall colours"
    else
        fail "recover the wall colours"
    fi
fi

rm -rf "$work"
[ "$failures" -eq 0 ]
