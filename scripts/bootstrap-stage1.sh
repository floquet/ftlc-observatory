#!/usr/bin/env bash
printf "%s\n" "$(date), $(tput bold)$(realpath "${BASH_SOURCE[0]}")$(tput sgr0)"

start_time=${SECONDS}

observatory="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_dir="${observatory}/../ftlc"

cd "${source_dir}" || exit 1

hostname -s
pwd

compiler=build/stage0
flags="-std=c++23 -O3 -Wall -Wextra -Wno-unused-parameter"

ls -lh "${compiler}"
sha256sum "${compiler}"
git --no-pager log -1 --oneline

echo "mkdir -p build/gen"
mkdir -p build/gen

echo "Build mkembed"
"${compiler}" -std=c++23 -O3 src/tools/mkembed.cpp -o build/mkembed || exit 1

echo "Generate embedded source"
build/mkembed src build/gen || exit 1

echo "Build mkimage"
"${compiler}" -std=c++23 -O3 -Isrc -Ibuild/gen src/tools/mkimage.cpp -o build/mkimage || exit 1

echo "Generate library image"
build/mkimage build/gen/libimage.bin build/gen/libimage_embed.cpp || exit 1

echo "Build stage1"
/usr/bin/time -v "${compiler}" $flags -Isrc -Ibuild/gen src/unity.cpp -static -o build/stage1 || exit 1

echo "Stage 1 bootstrap complete"
ls -lh build/stage1
sha256sum build/stage1

printf "\nTotal elapsed time: %d seconds\n" "$((SECONDS - start_time))"
date
