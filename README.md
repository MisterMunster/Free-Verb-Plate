# Free-Verb-Plate

**Free-Verb-Plate** is a specialized plate reverb plugin designed to emulate the lush, metallic, and dense character of classic plate reverberators. Built with JUCE and C++20, it features a tuned Feedback Delay Network (FDN) and extended modulation capabilities.

## Features

-   **Lush Plate Algorithm**: Uses a highly diffuse 8-channel FDN with prime-based delay times specifically tuned for plate characteristics (shorter, denser reflections).
-   **Deep Modulation**: Independent LFOs for each delay line add chorus-like shimmering and prevent metallic ringing, crucial for smooth plate tails.
-   **True Stereo**: Independent processing for Left and Right channels with cross-channel diffusion.
-   **Presets**:
    -   **Vocal Plate**: Bright, smooth tail perfect for vocals (1.2s decay).
    -   **Drum Plate**: Short, punchy, and dense (0.6s decay, zero pre-delay).
    -   **Large Plate**: massive, ethereal decay (3.5s) for cinematic textures.

## Controls

| Parameter | Description |
| :--- | :--- |
| **Decay** | RT60 decay time of the reverb tail (0.1s to 5.0s). |
| **Pre-Delay** | Delay before the reverb onset (0ms to 200ms). |
| **Size** | Size of the early reflection room simulation. |
| **Diffusion** | Input diffusion density / smearing of transients. |
| **Mix** | Dry/Wet blend (0% to 100%). |
| **High Cut** | Low-pass filter frequency for damping high frequencies in the tail. |
| **Low Cut** | High-pass filter frequency for cleaning up the low end. |
| **Mod Depth** | Intensity of the delay line modulation (Chorus/Shimmer). |
| **Mod Rate** | Speed of the modulation LFOs. |

## Installation

### Windows (Easy)
1.  Navigate to the `Installer_Package` folder (or download it).
2.  Run `Install.bat` as Administrator.
3.  The plugin (`Free-Verb-Plate.vst3`) will be installed to `C:\Program Files\Common Files\VST3`.

### Manual Installation
Copy the `build/FreeVerbPlate_artefacts/Release/VST3/Free-Verb-Plate.vst3` folder to your system's VST3 directory:
-   **Windows**: `C:\Program Files\Common Files\VST3`
-   **macOS**: `/Library/Audio/Plug-Ins/VST3`
-   **Linux**: `~/.vst3`

## Build Instructions

### Prerequisites
-   CMake 3.22+
-   C++20 Compiler (MSVC, Clang, GCC)

### Building
```bash
# Configure
cmake -S . -B build

# Build Release
cmake --build build --config Release
```

The compiled VST3 will be in `build/FreeVerbPlate_artefacts/Release/VST3/`.

## License

This project is licensed under the MIT License.
