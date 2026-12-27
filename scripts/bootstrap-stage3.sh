#!/usr/bin/env bash
printf "%s\n" "$(date), $(tput bold)$(realpath "${BASH_SOURCE[0]}")$(tput sgr0)"

start_time=${SECONDS}

observatory="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_dir="${observatory}/../ftlc"

cd "${source_dir}" || exit 1

hostname -s
pwd

compiler=build/stage2
flags="-std=c++23 -O3 -Wall -Wextra -Wno-unused-parameter"
memo=-DFTLC_RTMEMO_IMAGE=$(sha256sum build/gen/rtmemo.inc | cut -c1-64)

ls -lh "${compiler}"
sha256sum "${compiler}"
git --no-pager log -1 --oneline

echo "${memo}"

echo "Build stage3"
/usr/bin/time -v "${compiler}" $flags "$memo" -Isrc -Ibuild/gen src/unity.cpp -static -o build/stage3 || exit 1

echo "Stage 3 bootstrap complete"
ls -lh build/stage2 build/stage3
sha256sum build/stage2 build/stage3

echo "Verify binary fixed point"
cmp build/stage2 build/stage3 || exit 1

echo "Stage 2 and Stage 3 are byte-for-byte identical"

printf "\nTotal elapsed time: %d seconds\n" "$((SECONDS - start_time))"
date
