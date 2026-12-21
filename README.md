# 🍄 Wonder macOS Build

![Platform](https://img.shields.io/badge/Platform-macOS-black)
![Architecture](https://img.shields.io/badge/Architecture-ARM64-blue)
![Hardware](https://img.shields.io/badge/Hardware-Apple_M4-red)
![Version](https://img.shields.io/badge/Version-1.0-blue)
![Status](https://img.shields.io/badge/Status-Locally_Tested-success)
[![Engineering Validation](https://github.com/SantiaG090/Wonder-macOS-Build/actions/workflows/validate.yml/badge.svg)](https://github.com/SantiaG090/Wonder-macOS-Build/actions/workflows/validate.yml)

## Overview

An independent engineering project focused on macOS integration,
build automation, runtime configuration, performance optimization,
and application packaging for Super Mario Bros. Wonder Recomp.

This project is part of the Apple Silicon Gaming Lab initiative.

It builds upon the original static recompilation work developed
by BelmanteGu (Projeto Belmante).

## Original Project

The underlying recompilation technology is not developed
by this repository's author.

- Original developer: BelmanteGu
- Project: Super Mario Bros. Wonder Recomp
- Framework: SwitchGamesRecomp
- Upstream license: MIT

https://github.com/BelmanteGu/SwitchGamesRecomp

## Engineering Contributions

This repository focuses on documenting and sharing original
integration and configuration work:

- Apple Silicon build workflow validation.
- macOS runtime configuration.
- Vulkan and MoltenVK integration testing.
- Display refresh rate optimization.
- FIFO presentation configuration.
- Frame pacing improvements.
- macOS application bundle packaging.
- Application launcher development.
- Local code signing.
- Troubleshooting and technical documentation.
- Backup and recovery procedures.

## Testing Environment

| Component | Specification |
|---|---|
| Computer | MacBook Pro |
| Processor | Apple M4 |
| CPU | 10 cores |
| Unified memory | 16 GB |
| Architecture | ARM64 |
| Graphics API | Vulkan through MoltenVK |
| Build configuration | Release |
| Game version | 1.0.0 |

## Technical Results

| Feature | Local testing |
|---|---|
| Native ARM64 execution | Passed |
| Graphics rendering | Passed |
| Audio playback | Passed |
| Gameplay | Passed |
| Save data persistence | Passed |
| macOS application packaging | Passed |
| Finder launch | Passed |
| Display refresh rate optimization | Passed |
| FIFO presentation configuration | Tested |
| Cross-device compatibility | Not yet validated |

## Performance Optimization

Initial testing revealed intermittent frame pacing issues
and occasional stuttering.

The following configuration changes improved the gameplay
experience on the tested Apple M4 system:

- Display refresh rate set to 60 Hz.
- Release build configuration.
- FIFO presentation mode.
- Runtime environment configuration.

These observations are specific to the tested system and
do not constitute a universal performance guarantee.

## Technologies

- Apple Silicon
- ARM64 / AArch64
- C++
- Python
- Bash
- CMake
- Clang
- Vulkan
- MoltenVK
- SDL3
- macOS application bundles
- Code signing

## Project Status

Version 1.0 — Locally functional.

Documentation and reproducible automation scripts are
currently being prepared and reviewed for publication.

## Legal Disclaimer

This is an independent, unofficial engineering project.

This repository does not distribute:

- Game ROMs or game images.
- XCI or NSP files.
- Encryption keys.
- Nintendo firmware.
- Proprietary game assets.
- Recompiled proprietary game code.
- Complete playable game applications.

Users must obtain their own game files lawfully and ensure
that their activities comply with applicable laws and
licensing requirements.

This project is not affiliated with, endorsed by, or
sponsored by Nintendo.

All trademarks and intellectual property belong to their
respective owners.

## Credits

### Original Recompilation Technology

BelmanteGu — Projeto Belmante

Copyright (c) 2026 BelmanteGu

The upstream software is licensed under the MIT License.

### macOS Integration and Documentation

Santiago — SantiaG090

Mechatronics Engineer

Engineering integration, automation, runtime configuration,
local validation, and technical documentation.

AI-assisted engineering and documentation using ChatGPT.

## Related Projects

[Apple Silicon Gaming Lab](https://github.com/SantiaG090/Apple-Silicon-Gaming-Lab)

---

*Exploring the limits of Apple Silicon, one project at a time.*

## Getting Started

### 1. Clone this engineering repository

```bash
git clone https://github.com/SantiaG090/Wonder-macOS-Build.git
cd Wonder-macOS-Build
```

### 2. Check your development environment

```bash
bash scripts/check-environment.sh
```

The diagnostic checks macOS, ARM64 architecture,
development tools and the minimum CMake version.

No dependencies are installed automatically.

### 3. Read the technical documentation

- [Reproducibility reference](docs/reproducibility.md)
- [Installation guide](docs/installation.md)
- [Architecture](docs/architecture.md)
- [Performance](docs/performance.md)
- [Troubleshooting](docs/troubleshooting.md)

### 4. Consult the upstream project

[SuperMarioWonderRecomp](https://github.com/BelmanteGu/SuperMarioWonderRecomp)

Follow the authorized upstream documentation for source
code and runtime preparation.

## Reproducibility Status

- [x] Local development environment documented
- [x] Environment diagnostic implemented
- [x] Automated environment validation passed
- [ ] End-to-end reproduction on a clean machine
- [ ] Independent third-party validation

This repository does not include copyrighted game content.
