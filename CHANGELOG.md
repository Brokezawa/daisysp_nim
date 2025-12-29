# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-12-29

### Added
- Complete Nim wrapper for DaisySP library with 73 DSP modules
- 18 DSP utility functions from `Utility/dsp.h`
- LGPL/MIT license separation with three wrapper files:
  - `daisysp_lgpl.nim` - 18 LGPL-2.1 licensed modules
  - `daisysp_mit.nim` - 55 MIT licensed modules + 18 utility functions
  - `daisysp.nim` - Unified wrapper (all modules)
- Complete examples:
  - `examples/example.nim` - LGPL modules demonstration
  - `examples/comprehensive_example.nim` - All 73 modules
  - `examples/advanced_example.nim` - Buffer processing
- Test suite:
  - `tests/test_mit.nim` - MIT modules validation
  - `tests/test_dsp_utils.nim` - DSP utilities validation
- Comprehensive documentation:
  - `README.md` - Quick start and module list
  - `LICENSE.md` - License compliance guide
  - `GETTING_STARTED.md` - 5-minute tutorial
- Nimble tasks for testing and documentation generation

### Module Categories
- **Control** (4): Line, AdEnv, Adsr, Phasor
- **Drums** (5): AnalogBassDrum, AnalogSnareDrum, HiHat, SynthBassDrum, SyntheticSnareDrum
- **Dynamics** (4): Balance, Compressor, CrossFade, Limiter
- **Effects** (14): Bitcrush, Fold, ReverbSc, Autowah, Chorus, Decimator, Flanger, Overdrive, PitchShifter, Phaser, SampleRateReducer, Tremolo, Wavefolder
- **Filters** (13): AllPass, Atone, Biquad, Comb, Mode, MoogLadder, NlFilt, Tone, Fir, LadderFilter, OnePole, Svf, Soap
- **Noise** (6): ClockedNoise, Dust, FractalNoise, Grainlet, Particle, WhiteNoise
- **Physical Modeling** (7): Pluck, PolyPluck, Drip, KarplusString, ModalVoice, Resonator, StringVoice
- **Sampling** (1): GranularPlayer
- **Synthesis** (11): BlOsc, Fm2, FormantOsc, HarmonicOsc, Oscillator, OscillatorBank, VariableSawOsc, VariableShapeOsc, Vosim, ZOscillator
- **Utility** (8): Jitter, Port, DcBlock, DelayLineFloat, Looper, Metro, MayTrig, SampleHold, SmoothRandom

### Technical Features
- Zero-overhead C++ interop
- Type-safe Nim API
- Automatic C++ compilation via `{.compile.}` pragma
- Support for C++ templates (DelayLine, HiHat, Looper enums)
- Reference parameter handling (CrossFade)
- Block-based processing (Limiter)
- Real-time safe operations
- C++14 standard compilation

[1.0.0]: https://github.com/Brokezawa/daisysp_nim/releases/tag/v1.0.0
