# Troubleshooting Guide

## Overview

This document records technical issues encountered during
the local integration of Super Mario Bros. Wonder Recomp
on an Apple M4 MacBook Pro.

## Issue 01: Missing Runtime Data

### Symptoms

The application failed to initialize because the required
analysis/main.bin file could not be located.

### Diagnostic Process

- Inspected the runtime directory structure.
- Verified the existence of required files.
- Reviewed runtime paths and environment variables.
- Checked the application working directory.

### Resolution

Verified the required runtime data locations and
configured the launcher to use the appropriate paths.

Status: Resolved during local testing.

## Issue 02: Intermittent Stuttering

### Symptoms

- Occasional gameplay slowdowns.
- Inconsistent frame pacing.
- Intermittent cinematic stuttering.

### Diagnostic Process

- Reviewed the Release build configuration.
- Evaluated display refresh rate settings.
- Reviewed Vulkan presentation configuration.

### Resolution

- Changed the display refresh rate to 60 Hz.
- Configured FIFO presentation mode.
- Validated gameplay after configuration changes.

Status: Noticeably improved during local testing.

## Issue 03: Initial Black Screen

### Symptoms

The packaged macOS application initially displayed
a black screen before completing startup.

### Observations

The application eventually initialized successfully.
Subsequent launches completed without the same delay.

Status: Not reproduced in subsequent local tests.

Root cause: Not conclusively established.

## Issue 04: Application Packaging

### Objective

Provide a convenient macOS application that can
be launched directly from Finder.

### Implementation

- Created a standard macOS application bundle.
- Configured Info.plist.
- Developed a custom launcher.
- Configured runtime resource paths.
- Added application logging.
- Validated application startup.

Status: Successfully tested locally.

## Issue 05: Save Data Persistence

### Validation

- Started the application.
- Played the first level.
- Closed the application.
- Relaunched the application.
- Verified that gameplay progress was retained.

Status: Passed during local testing.

## Diagnostic Methodology

The following engineering principles were applied:

1. Identify and reproduce the problem.
2. Inspect logs and runtime configuration.
3. Identify possible causes.
4. Apply controlled configuration changes.
5. Validate application behavior.
6. Document results and limitations.
7. Preserve a working backup.

## Known Limitations

- Testing was performed on one Apple M4 system.
- Full game completion has not been validated.
- Cross-device compatibility remains unverified.
- Some performance improvements are qualitative.
- Additional testing is required before generalizing results.
