# System Architecture

## 1. Introduction

This document describes the macOS integration of Super Mario Bros. Wonder Recomp on Apple Silicon.

The original static recompilation technology was developed by BelmanteGu (Projeto Belmante).

## 2. Architecture Overview

```mermaid
flowchart TD
    A[Game Data] --> B[Upstream Recompilation Framework]
    B --> C[Generated C++ Code]
    C --> D[Clang ARM64 Compilation]
    D --> E[Native Executable]
    E --> F[Runtime Layer]
    F --> G[Vulkan]
    G --> H[MoltenVK]
    H --> I[Metal]
    I --> J[Apple M4 GPU]
    K[macOS Application Bundle] --> L[Custom Launcher]
    L --> E
```

## 3. Hardware Environment

| Component | Specification |
|---|---|
| Computer | MacBook Pro |
| Processor | Apple M4 |
| CPU cores | 10 |
| Performance cores | 4 |
| Efficiency cores | 6 |
| Unified memory | 16 GB |
| Architecture | ARM64 |
| Display resolution | 3024 x 1964 |
| Optimized refresh rate | 60 Hz |

## 4. Software Components

| Component | Responsibility |
|---|---|
| CMake | Build configuration |
| Clang | Native compilation |
| C++ | Recompiled code and runtime |
| Vulkan | Graphics API |
| MoltenVK | Vulkan-to-Metal translation |
| SDL3 | Platform integration |
| Bash | Runtime automation |

## 5. Runtime Configuration

The custom launcher manages:

- Runtime working directory.
- Environment variables.
- Graphics configuration.
- Language configuration.
- Presentation mode.
- Runtime logging.
- Executable initialization.

## 6. Performance Engineering

Initial testing revealed intermittent stuttering.

The following configurations were evaluated:

- Release compilation.
- 60 Hz display refresh rate.
- FIFO presentation mode.
- Runtime graphics configuration.

Reducing the display refresh rate from ProMotion to 60 Hz noticeably improved frame pacing during local gameplay tests.

## 7. Application Packaging

The application follows the standard macOS bundle structure.

```text
Super Mario Bros. Wonder.app/
    Contents/
        Info.plist
        MacOS/
            WonderLauncher
        Resources/
            Application resources
```

The complete playable application is not distributed through this repository.

## 8. Local Validation

- Successful application startup.
- Native execution on Apple M4.
- Functional graphics rendering.
- Functional audio playback.
- Playable first level.
- Save data persistence.
- Application launch through Finder.

## 9. Current Limitations

- Testing is limited to one Apple M4 system.
- Full game completion has not been validated.
- Cross-device compatibility remains unverified.
- Quantitative performance benchmarks are pending.
- Exact upstream source revision remains unverified.

## 10. Engineering Scope

The original recompilation framework remains the work of its respective developers.

Our contributions concern macOS integration, configuration, automation, packaging, and local technical validation.
