#!/bin/bash
# SPDX-License-Identifier: GPL-2.0-only
# PERFECT-OS Googlebook spacecraft: fetch the spacecraft kernel source.
set -e
DEST="${1:-$HOME/PERFECT-OS-spacecraft-kernel}"
if [ -d "$DEST/.git" ]; then
  git -C "$DEST" fetch origin 17-qpr2-spacecraft
  git -C "$DEST" checkout 17-qpr2-spacecraft
  git -C "$DEST" pull --ff-only
else
  git clone --branch 17-qpr2-spacecraft https://github.com/GrapheneOS/kernel_pixel.git "$DEST"
fi
# Exact upstream ARM64 compiler (Clang r596125):
cd "$DEST/prebuilts/clang/host/linux-arm64" 2>/dev/null || {
  mkdir -p "$DEST/prebuilts/clang/host"
  git clone --no-checkout https://android.googlesource.com/platform/prebuilts/clang/host/linux-arm64 "$DEST/prebuilts/clang/host/linux-arm64"
  cd "$DEST/prebuilts/clang/host/linux-arm64"
}
git fetch origin android17-qpr2-release
git restore --source=FETCH_HEAD --worktree -- clang-r596125
./clang-r596125/bin/clang --version
echo "spacecraft kernel ready in $DEST"
