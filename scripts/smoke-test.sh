#!/usr/bin/env bash
printf "%s\n" "$(date), $(tput bold)$(realpath "${BASH_SOURCE[0]}")$(tput sgr0)"

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root" || exit 1

hostname -s
pwd

command -v ftlc || exit 1
ftlc --version
sha256sum "$(command -v ftlc)"

build="$(mktemp -d)" || exit 1
trap 'rm -rf "$build"' EXIT

echo "=== C23 ==="
ftlc -std=c23 tests/smoke-c23.c -o "$build/smoke-c23" || exit 1

output="$("$build/smoke-c23")" || exit 1
printf "%s\n" "$output"
[[ "$output" == "C23: 42" ]] || exit 1
echo "PASS"

echo "=== C++23 ==="
ftlc -std=c++23 tests/smoke-cxx23.cpp -o "$build/smoke-cxx23" || exit 1

output="$("$build/smoke-cxx23")" || exit 1
printf "%s\n" "$output"
[[ "$output" == "C++23: 49" ]] || exit 1
echo "PASS"

echo "All smoke tests passed."
date
