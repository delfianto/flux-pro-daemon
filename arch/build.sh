#!/usr/bin/env bash
# Build the Arch package with arch/ as the working directory, so makepkg keeps
# its src/ and pkg/ trees inside arch/ (both gitignored).
set -euo pipefail

recipe=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
repo=$(cd -- "$recipe/.." && pwd -P)

archive=fluxpro-source.tar.gz
rm -f -- "$recipe/$archive"
tar -czf "$recipe/$archive" --exclude=arch -C "$repo" \
    Cargo.toml Cargo.lock rust-toolchain.toml LICENSE src tests packaging

cd -- "$recipe"
export PKGDEST="${PKGDEST:-$recipe/pkg}"
mkdir -p -- "$PKGDEST"
makepkg "$@"
