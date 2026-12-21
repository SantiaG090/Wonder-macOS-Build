# Reproducibility Reference

## Environment Snapshot

Recorded on December 21, 2026.

### Hardware and Operating System

| Component | Configuration |
|---|---|
| Hardware | Apple MacBook Pro |
| Processor | Apple M4 |
| Memory | 16 GB |
| Architecture | ARM64 |
| macOS | 27.3 |
| macOS build | 26C62 |

### Development Toolchain

| Tool | Recorded version |
|---|---|
| Xcode | 27.3 |
| Xcode build | 27C47 |
| Apple Clang | 21.0.0 |
| Clang build | 2100.5.3.3 |
| CMake | 4.5.2 |
| Ninja | 1.13.2 |
| System Python | 3.9.6 |
| Homebrew Python | 3.12.16 |
| SDL3 | 3.4.22 |
| SDL2 Compatibility | 2.32.76 |
| MoltenVK | 1.4.2 |
| Vulkan Headers | 1.4.370.0 |
| Vulkan Loader | 1.4.370.0 |

These versions describe the recorded local environment.
They are not established minimum requirements, and some
may differ from the original compilation environment.

## Upstream Source Identification

Original project: Super Mario Bros. Wonder Recomp.

Author: BelmanteGu / Projeto Belmante.

Upstream framework:
https://github.com/BelmanteGu/SwitchGamesRecomp

The local source was obtained as a ZIP archive without
Git metadata. The exact upstream commit is unverified.

### SHA-256 File Fingerprints

CMakeLists.txt:
53b4e3184928db0f9dc11245ffb87351098a555951c0d297437d935643316595

README.md:
c2dffed808477f7cac46c19a3c6c3cb75354c4a260d9b70de785a3b2ba9527be

LICENSE:
6466066caf0162b4af89a3108a778843fa21f98dc8a0bc254fe08ededd04faa3

These fingerprints identify three local source files,
not the complete source tree.

## Reproducibility Status

- [x] Hardware identified
- [x] Operating system identified
- [x] Installed toolchain versions recorded
- [x] Selected source fingerprints recorded
- [ ] Exact upstream revision identified
- [ ] Clean-environment build independently reproduced
- [ ] Cross-device compatibility verified

## Distribution Policy

This repository distributes engineering documentation
and authorized tooling only.

Game files, encryption keys, firmware, proprietary assets
and compiled game binaries are not included.
## Upstream Repositories

- [SuperMarioWonderRecomp](https://github.com/BelmanteGu/SuperMarioWonderRecomp)
- [SwitchGamesRecomp](https://github.com/BelmanteGu/SwitchGamesRecomp)

## Declared Build Requirements

| Component | Requirement |
|---|---|
| CMake | 3.25 or newer |
| Languages | C and C++ |
| CMake project | SwitchGamesRecomp |
| Target architecture | ARM64 for this integration |

## Existing Engineering Tools

- [Application launcher](../scripts/launch.sh)
- [Architecture verification](../scripts/verify.sh)
- [Application packaging](../scripts/package-app.sh)
- [Local backup utility](../scripts/backup.sh)

## Additional Documentation

- [Architecture](architecture.md)
- [Installation](installation.md)
- [Performance](performance.md)
- [Troubleshooting](troubleshooting.md)

## Known Reproducibility Limitations

- Original Git commit could not be recovered.
- Original CMake cache is no longer available.
- Exact compiler flags have not been independently recovered.
- A clean build on another machine remains unverified.

The upstream project should be consulted for its authorized
source code and original documentation.
