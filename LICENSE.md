# DaisySP Nim Wrapper License

This wrapper includes bindings to two sets of modules with different licenses:

## MIT Licensed Modules (daisysp_mit.nim)

The following modules are from the main DaisySP library and are licensed under MIT:

- Control: AdEnv, Adsr, Phasor
- Drums: AnalogBassDrum, AnalogSnareDrum, HiHat, SynthBassDrum, SyntheticSnareDrum
- Dynamics: CrossFade, Limiter
- Effects: Autowah, Chorus, Decimator, Flanger, Overdrive, PitchShifter, Phaser,
          SampleRateReducer, Tremolo, Wavefolder
- Filters: Fir, LadderFilter, OnePole, Svf, Soap
- Noise: ClockedNoise, Dust, FractalNoise, Grainlet, Particle, WhiteNoise
- Physical Modeling: Drip, KarplusString, ModalVoice, Resonator, StringVoice
- Sampling: GranularPlayer
- Synthesis: Fm2, FormantOsc, HarmonicOsc, Oscillator, OscillatorBank,
            VariableSawOsc, VariableShapeOsc, Vosim, ZOscillator
- Utility: DcBlock, DelayLineFloat, Looper, Metro, MayTrig, SampleHold, SmoothRandom

See: https://opensource.org/licenses/MIT

## LGPL-2.1 Licensed Modules (daisysp_lgpl.nim)

The remaining modules are from DaisySP-LGPL and are licensed under LGPL-2.1:

- Control: Line
- Dynamics: Balance, Compressor  
- Effects: Bitcrush, Fold, ReverbSc
- Filters: AllPass, Atone, Biquad, Comb, Mode, MoogLadder, NlFilt, Tone
- Physical Modeling: Pluck, PolyPluck
- Synthesis: BlOsc
- Utility: Jitter, Port

See: https://opensource.org/license/lgpl-2-1/

## Nim Wrapper Code

The Nim wrapper code itself (daisysp.nim, daisysp_mit.nim, daisysp_lgpl.nim) 
can be used under either MIT OR LGPL-2.1 license, at your choice.

## Usage Recommendations

- If you only use `import daisysp_mit`, your project can be MIT licensed
- If you use `import daisysp_lgpl` or `import daisysp`, your project must comply with LGPL-2.1
- The LGPL-2.1 license allows static linking if you provide object files for relinking
- Consult a lawyer for specific legal advice on license compliance

## Upstream Sources

- DaisySP: https://github.com/electro-smith/DaisySP (MIT)
- DaisySP-LGPL: https://github.com/electro-smith/DaisySP-LGPL (LGPL-2.1)
