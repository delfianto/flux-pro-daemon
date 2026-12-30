#!/usr/bin/env bash
# Build the Arch package with arch/ as the working directory, so makepkg keeps
# its src/ and pkg/ trees inside arch/ (both gitignored).
set -euo pipefail

recipe=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
repo=$(cd -- "$recipe/.." && pwd -P)

archive=fluxpro-source.tar.gz
source_paths=(Cargo.toml Cargo.lock rust-toolchain.toml LICENSE src tests packaging)
# Match the timestamp used for the checksummed release archive.
source_epoch=1798618073
git -C "$repo" archive --format=tar --mtime="@$source_epoch" HEAD^{tree} "${source_paths[@]}" \
    | gzip -n > "$recipe/$archive"

cd -- "$recipe"
export PKGDEST="${PKGDEST:-$recipe/pkg}"
export SRCDEST="${SRCDEST:-$recipe/src}"
export BUILDDIR="${BUILDDIR:-$recipe/src/build}"
mkdir -p -- "$PKGDEST"
makepkg "$@"
