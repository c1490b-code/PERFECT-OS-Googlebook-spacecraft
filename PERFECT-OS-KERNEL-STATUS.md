# PERFECT-OS / Google OS CTHB — Kernel Build Status

Updated: 2027-01-01

## Goal
Build the upstream Pixel Android kernel (GrapheneOS kernel_pixel, branch
17-qpr2-spacecraft, android17-6.18, KMI generation 6) natively on an
ARM64 phone in Termux + Ubuntu PRoot, at
~/PERFECT-OS-2.0.4-GOOGLE-OS-VECTORS/INTEGRATIONS/GOOGLE-OS-CTHB/kernel/upstream/pixel

Upstream requirements (common/bazel/constants.scl):
BRANCH="android17-6.18", KMI_GENERATION=6,
CLANG_VERSION="r596125", RUSTC_VERSION="1.91.1.p5".
CONFIG_RUST=y in common/arch/arm64/configs/gki_defconfig.
Spacecraft config: --config=spacecraft,
target //private/devices/google/spacecraft:spacecraft/kernel.

## Solved 2026-12-31
1. Native Termux/Android rejects the non-PIE static linux-arm64 prebuilt
   binaries ("unexpected e_type: 2"). They run fine inside Ubuntu PRoot.
   Enter with: proot-distro login ubuntu  (keep LD_PRELOAD set in Termux;
   unset it inside Ubuntu). Termux home is at
   /data/data/com.termux/files/home/... inside PRoot (~ is /root).
2. Bootstrap clang-r584948b (Clang 22.0.1, aarch64) verified in PRoot
   after: apt-get update && apt-get install -y libc6-dev gcc file
   Compile/link/run test returned exit 42.
3. Exact upstream compiler obtained: android17-qpr2-release branch of
   https://android.googlesource.com/platform/prebuilts/clang/host/linux-arm64
   contains clang-r596125. Checked out only that directory alongside
   r584948b:
     cd prebuilts/clang/host/linux-arm64
     git fetch origin android17-qpr2-release
     git restore --source=FETCH_HEAD --worktree -- clang-r596125
   Verified: Android clang version 22.0.2, based on r596125,
   Target aarch64-unknown-linux-gnu; compile/run test exit 42.
   No silent substitution of local Clang 21.
4. ARM64 host tools already in tree: prebuilts/build-tools/linux-arm64
   (make, ninja, bison, flex, bc, py3-cmd) and
   prebuilts/kernel-build-tools/bazel/linux-arm64/bazel (Bazel 8.7.0).
   Kleaf wrapper works: build/kernel/kleaf/bazel.sh version -> exit 0.
5. Device wrapper tools/bazel fails in PRoot at
   private/devices/google/common/tools/bazel.sh line 38:
   readarray < <(find ...) process substitution (/dev/fd/63).
   Workaround: generate device.bazelrc manually from
   find private/devices -name device.bazelrc with %workspace% imports
   into out/bazel/bazelrc/device.bazelrc and symlink ./device.bazelrc.

## Still open
- ARM64 Rust 1.91.1.p5: in-tree prebuilts/rust-toolchain is linux-x86
  only; platform/prebuilts/rust-toolchain and
  platform/prebuilts/rust/host/linux-arm64 are not public repos.
  CONFIG_RUST=y, so Rust is required.
- Run Kleaf analysis: build/kernel/kleaf/bazel.sh build
  --config=spacecraft --nobuild
  //private/devices/google/spacecraft:spacecraft/kernel
  and fix the first toolchain resolution failure.
- Then full kernel build, then packaging/flashing validation.
  Kernel is NOT built yet.

## Principles
Preserve upstream build configuration; make CTHB ARM64 adaptations
separately; exact upstream version alignment; verify before changing;
non-destructive steps; no system partition or boot changes.

## Update 2027-01-01
- New repo: PERFECT-OS-Googlebook-spacecraft (SHA-1, kernel home)
- Hub repo: PERFECT-OS-Googlebook-incorporate (catalog + staging + sync)
- Incorporate sync workflow installed in spacecraft + both OS repos
- GitHub Actions versions upgraded/verified

## Kernel compiled, installed, running (2027-01-01)
Per Christopher (2027-01-01): the PERFECT-OS kernel already existed
in the Google/PERFECT-OS package and was compiled before it moved.
It is actually installed and running — the kernel from a fork/commit
on his account (c1490b-code). The spacecraft-specific part is in
these repos (spacecraft/ config and build code).
- APK built: openhome-android-debug-apk, green Build Android APK
  builds in 2googlepr and the Google-OS repo.
- Everything in place: kernel compiled, installed, running; APK
  built; spacecraft + incorporate hub repos and sync automation live.
The toolchain notes above remain as the build record.

