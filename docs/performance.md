# Performance Optimization

## 1. Testing Environment

- MacBook Pro with Apple M4.
- 10-core CPU.
- 16 GB unified memory.
- ARM64 architecture.
- Vulkan through MoltenVK.
- Release build configuration.

## 2. Initial Observations

The initial native execution was successful.

However, gameplay testing revealed:

- Intermittent stuttering.
- Inconsistent frame pacing.
- Occasional cinematic interruptions.
- Minor gameplay slowdowns.

Graphics rendering and audio were functional.

## 3. Optimization Strategy

### Release Compilation

The application was compiled using the Release
configuration with the following compiler flags:

- -O3
- -DNDEBUG

### Display Refresh Rate

The display refresh rate was changed from
ProMotion to a fixed 60 Hz configuration.

This adjustment noticeably reduced intermittent
stuttering during local gameplay testing.

### FIFO Presentation Mode

FIFO presentation mode was enabled through
the runtime environment configuration.

Environment variable:

    NX_FIFO=1

### Runtime Configuration

The following environment variables were used
during local testing:

    NX_LANGUAGE=es-419
    NX_HANDHELD=1
    NX_FSR=1
    NX_FIFO=1

## 4. Observed Results

| Feature | Initial test | Final test |
|---|---|---|
| Gameplay | Intermittent stuttering | Smoother |
| Frame pacing | Inconsistent | Improved |
| Audio | Functional | Functional |
| Graphics | Functional | Functional |
| Save persistence | Functional | Functional |
| Application startup | Functional | Functional |

## 5. Final Configuration

The locally tested application uses:

- Native ARM64 execution.
- Release compilation.
- Fixed 60 Hz display refresh rate.
- FIFO presentation mode.
- Vulkan through MoltenVK.
- Custom macOS application launcher.

## 6. Benchmark Limitations

The improvements documented here are based on
qualitative observations during local gameplay.

Formal FPS, frame-time, CPU utilization, GPU
utilization, and thermal measurements have not
yet been collected.

Results may vary across Apple Silicon devices
and macOS versions.

## 7. Future Work

- Quantitative frame-time analysis.
- Average and minimum FPS measurements.
- CPU and GPU utilization monitoring.
- Memory consumption analysis.
- Thermal performance testing.
- ProMotion versus fixed 60 Hz comparison.
- Compatibility testing across Apple Silicon chips.
