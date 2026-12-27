#!/usr/bin/env bash
printf "%s\n" "$(date), $(tput bold)$(realpath "${BASH_SOURCE[0]}")$(tput sgr0)"

start_time=${SECONDS}

observatory="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_dir="${observatory}/../ftlc"

cd "${source_dir}" || exit 1

hostname -s
pwd

top="${PWD}"
compiler="${top}/build/stage1"

ls -lh "${compiler}"
sha256sum "${compiler}"
git --no-pager log -1 --oneline

echo "Create runtime training directory"
mkdir -p build/rtmemo || exit 1

n=0

for f in src/tools/train/*.c src/tools/train/*.cpp
do
    for o in -O0 -O3
    do
        n=$((n+1))
        mkdir -p "build/rtmemo/${n}" || exit 1

        printf "Training %3d: %s %s\n" "${n}" "${o}" "${f}"

        (
            cd build/rtmemo || exit 1
            FTLC_RTMEMO_RECORD="${PWD}/${n}" \
            FTLC_NOCACHE=1 \
            "${compiler}" "${o}" "${top}/${f}" -o /dev/null
        ) || exit 1
    done
done

echo "Generate embedded runtime cache"
build/mkembed --rtmemo build/rtmemo build/gen || exit 1

printf "\nTraining compilations: %d\n" "${n}"
du -sh build/rtmemo
ls -lh build/gen/rtmemo.inc
sha256sum build/gen/rtmemo.inc

printf "\nTotal elapsed time: %d seconds\n" "$((SECONDS - start_time))"
date
