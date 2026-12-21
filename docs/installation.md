# Installation Guide

## 1. Introduction

This guide describes the requirements and general workflow
for reproducing the macOS integration documented in this
repository.

This repository does not contain a playable game or
proprietary game files.

## 2. System Requirements

### Tested Hardware

- MacBook Pro with Apple M4.
- 10-core CPU.
- 16 GB unified memory.
- ARM64 architecture.

### Software Requirements

- macOS.
- Xcode Command Line Tools.
- Git.
- CMake.
- Python 3.
- Clang.
- Vulkan.
- MoltenVK.
- SDL3.

## 3. Development Environment

Install the Xcode Command Line Tools:

    xcode-select --install

Verify the system architecture:

    uname -m

Expected result:

    arm64

Verify the development tools:

    git --version
    cmake --version
    clang --version
    python3 --version

## 4. Upstream Project

The original recompilation framework is maintained
by BelmanteGu (Projeto Belmante).

Framework repository:

https://github.com/BelmanteGu/SwitchGamesRecomp

Consult the original project's documentation for
supported versions, dependencies, and build requirements.

The exact upstream revision used during local testing
has not yet been identified.

## 5. Game Requirements

The locally tested game version was:

- Super Mario Bros. Wonder.
- Version 1.0.0.

Users must obtain all required game data lawfully
and comply with applicable laws and licensing requirements.

This repository does not provide proprietary game
files, encryption keys, firmware, or instructions
for bypassing access controls.

## 6. Integration Workflow

The general engineering workflow consists of:

1. Preparing the macOS development environment.
2. Reviewing the upstream project documentation.
3. Building the authorized software components.
4. Configuring the local runtime environment.
5. Validating native ARM64 execution.
6. Evaluating graphics and audio functionality.
7. Optimizing frame pacing.
8. Packaging the locally built application.
9. Validating application startup and persistence.

## 7. Performance Configuration

For the tested Apple M4 system, setting the display
refresh rate to 60 Hz noticeably improved frame pacing.

See performance.md for additional information.

## 8. Validation Checklist

- [ ] Development tools installed.
- [ ] ARM64 architecture confirmed.
- [ ] Required dependencies available.
- [ ] Upstream software successfully compiled.
- [ ] Application startup successful.
- [ ] Graphics rendering functional.
- [ ] Audio playback functional.
- [ ] Save data persistence verified.
- [ ] Performance configuration evaluated.

## 9. Troubleshooting

See troubleshooting.md for documented technical
issues and their locally tested solutions.

## 10. Reproducibility Status

The integration was successfully tested on one
Apple M4 MacBook Pro.

A complete clean-install reproduction test and
cross-device compatibility testing remain pending.

This guide will be expanded as the automation
scripts are reviewed and validated.
