# Mesa Zink for Winlator — Android ARM64 build scaffold

This repository builds an **experimental Android ARM64/Bionic Mesa Zink runtime** with GitHub Actions and packages the build output for inspection.

Target hardware: Nothing Phone 3a (A059), Qualcomm Adreno 810, using the device's existing Vulkan implementation (for example, the already-installed Turnip driver).

## Important compatibility warning

A successful Mesa build is **not** proof that the result can be dropped into Winlator 11.2 Legacy. Winlator's graphics-driver packaging, loader ABI, Android/Bionic dependencies, Vulkan loader path, and its own Zink integration must match. Zink is an Android-side OpenGL-on-Vulkan implementation; it is not a Windows DLL and must not be copied into the Wine prefix.

The first artifact is therefore a **diagnostic/experimental package**, not an automatic installer. It contains libraries, build metadata, checksums, and inspection scripts. Do not replace Winlator files until the artifact has been checked against the exact Winlator 11.2 Legacy driver layout and a backup exists.

## Build with GitHub Actions

1. Upload this repository's contents to `Deathblinger1/Mesa-Zink-Wine` (repository root).
2. Open **Actions → Build Mesa Zink (Android ARM64)**.
3. Select **Run workflow**.
4. Keep the default Mesa ref initially, or select a known tag/commit.
5. Download the `mesa-zink-android-arm64` artifact from the completed run.

The workflow is manually triggered so it does not consume runner time on every small documentation change.

## Build target

- Android ARM64 / Bionic, using the Android NDK.
- Gallium Zink only (no Mesa Vulkan driver is built).
- Android platform support.
- Vulkan is expected to be supplied by the Android runtime/device; this build does not bundle or replace Turnip.

## What is deliberately not automated yet

- Installing into Winlator's private application directory.
- Replacing any Winlator driver files.
- Copying libraries into a Wine prefix.
- Claiming HOI4 compatibility before runtime tests.

Those steps require the exact Winlator 11.2 Legacy driver layout and a device-side smoke test. A generic Linux/glibc ARM64 build is not interchangeable with Android/Bionic.

## Artifact contents

- `lib/`: built Mesa shared libraries (layout depends on the selected Mesa revision).
- `metadata/`: build ref, NDK version, Meson configuration, and SHA-256 checksums.
- `scripts/inspect.sh`: reports ELF architecture and shared-library dependencies when run in a compatible Android shell.
- `INSTALLATION-STATUS.txt`: explains why this initial package is not a one-click installer.

## Local inspection

Extract the artifact and run:

```sh
sh scripts/inspect.sh /path/to/extracted/package
```

On-device validation should first be performed in a separate test copy, not by overwriting the active Winlator driver.
