#!/usr/bin/env bash
printf "%s\n" "$(date), $(tput bold)$(realpath "${BASH_SOURCE[0]}")$(tput sgr0)"

start_time=${SECONDS}

observatory="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_dir="${observatory}/../ftlc"

cd "${source_dir}" || exit 1

hostname -s
pwd

cxx="${1:-g++}"

if [ "$#" -eq 0 ]; then
    if ! declare -F spack >/dev/null; then
        source "${HOME}/spacktivity/genesis/share/spack/setup-env.sh"
    fi
    echo "spack load gcc@16.2.0/qvyh772"
    spack load gcc@16.2.0/qvyh772 || exit 1
fi

command -v "$cxx" || exit 1
"$cxx" --version
git --no-pager log -1 --oneline

echo "mkdir -p build/gen"
mkdir -p build/gen

echo "Build mkembed"
"$cxx" -std=c++23 -O3 src/tools/mkembed.cpp -o build/mkembed || exit 1

echo "Generate embedded source"
build/mkembed src build/gen || exit 1

echo "Build mkimage"
"$cxx" -std=c++23 -O3 -pthread -Isrc -Ibuild/gen src/tools/mkimage.cpp -o build/mkimage || exit 1

echo "Generate library image"
build/mkimage build/gen/libimage.bin build/gen/libimage_embed.cpp || exit 1

echo "Build stage0"
/usr/bin/time -v "$cxx" -std=c++23 -O0 -pthread -w -Isrc -Ibuild/gen src/unity.cpp -o build/stage0 || exit 1

echo "Stage 0 bootstrap complete"
ls -lh build/stage0

printf "\nTotal elapsed time: %d seconds\n" "$((SECONDS - start_time))"
date
