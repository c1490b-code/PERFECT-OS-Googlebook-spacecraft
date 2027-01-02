# PERFECT-OS Googlebook spacecraft

Kernel target for PERFECT-OS / Google OS CTHB, codename **spacecraft**.
Built natively on ARM64 (Termux + Ubuntu PRoot on phone; Googlebook
development machine to follow).

- Upstream kernel: android17-6.18, KMI generation 6
- Compiler: Clang r596125 (22.0.2), aarch64 — verified running in PRoot
- Rust: 1.91.1.p5 required (CONFIG_RUST=y) — toolchain notes in status doc
- Status (per Christopher, 2027-01-01): kernel compiled before it moved, installed and running (kernel from a fork/commit on his account); APK built (openhome-android-debug-apk); everything in place
- Bazel/Kleaf: Bazel 8.7.0 linux-arm64, wrapper verified
- Config: --config=spacecraft
- Target: //private/devices/google/spacecraft:spacecraft/kernel

Get the kernel source with ./spacecraft/fetch-kernel.sh, then build with
./spacecraft/build_spacecraft.sh. Full status: PERFECT-OS-KERNEL-STATUS.md
