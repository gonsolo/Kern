#!/bin/sh
# Stage 0 tests: compile and run programs, check proofs.
set -u
cd "$(dirname "$0")/.."
cargo build -q || exit 1
kern0=target/debug/kern0
work=$(mktemp -d)
failures=0
pass() { echo "ok   $1"; }
fail() { echo "FAIL $1"; failures=$((failures + 1)); }

for expected in tests/kern0/*.expected; do
    name=$(basename "$expected" .expected)
    if $kern0 build "tests/kern0/$name.kern" -o "$work/$name" && "$work/$name" > "$work/$name.out" && cmp -s "$work/$name.out" "$expected"; then
        pass "run $name"
    else
        fail "run $name"
    fi
done

for file in tests/kern0/basics.kern tests/kern0/proofs.kern; do
    if $kern0 prove "$file" > /dev/null 2>&1; then pass "prove $file"; else fail "prove $file"; fi
done
if $kern0 prove tests/kern0/false_theorem.kern > /dev/null 2>&1; then
    fail "reject tests/kern0/false_theorem.kern"
else
    pass "reject tests/kern0/false_theorem.kern"
fi

rm -rf "$work"
[ "$failures" -eq 0 ]
