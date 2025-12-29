## DaisySP-MIT - Nim wrapper for DaisySP MIT-Licensed Modules
## 
## This module provides Nim bindings to the MIT-licensed DaisySP modules.
##
## License: MIT
##
## Categories:
## - Control: AdEnv, Adsr, Phasor
## - Drums: AnalogBassDrum, AnalogSnareDrum, HiHat, SynthBassDrum, SyntheticSnareDrum
## - Dynamics: CrossFade, Limiter
## - Effects: Autowah, Chorus, Decimator, Flanger, Overdrive, PitchShifter, Phaser,
##            SampleRateReducer, Tremolo, Wavefolder
## - Filters: Fir, LadderFilter, OnePole, Svf, Soap
## - Noise: ClockedNoise, Dust, FractalNoise, Grainlet, Particle, WhiteNoise
## - Physical Modeling: Drip, KarplusString, ModalVoice, Resonator, StringVoice
## - Sampling: GranularPlayer
## - Synthesis: Fm2, FormantOsc, HarmonicOsc, Oscillator, OscillatorBank,
##              VariableSawOsc, VariableShapeOsc, Vosim, ZOscillator
## - Utility: DcBlock, DelayLineFloat, Looper, Metro, MayTrig, SampleHold, SmoothRandom

import os

# MIT-licensed DaisySP modules
{.compile: "DaisySP/Source/Control/adenv.cpp".}
{.compile: "DaisySP/Source/Control/adsr.cpp".}
{.compile: "DaisySP/Source/Control/phasor.cpp".}
{.compile: "DaisySP/Source/Drums/analogbassdrum.cpp".}
{.compile: "DaisySP/Source/Drums/analogsnaredrum.cpp".}
{.compile: "DaisySP/Source/Drums/hihat.cpp".}
{.compile: "DaisySP/Source/Drums/synthbassdrum.cpp".}
{.compile: "DaisySP/Source/Drums/synthsnaredrum.cpp".}
{.compile: "DaisySP/Source/Dynamics/crossfade.cpp".}
{.compile: "DaisySP/Source/Dynamics/limiter.cpp".}
{.compile: "DaisySP/Source/Effects/autowah.cpp".}
{.compile: "DaisySP/Source/Effects/chorus.cpp".}
{.compile: "DaisySP/Source/Effects/decimator.cpp".}
{.compile: "DaisySP/Source/Effects/flanger.cpp".}
{.compile: "DaisySP/Source/Effects/overdrive.cpp".}
{.compile: "DaisySP/Source/Effects/phaser.cpp".}
{.compile: "DaisySP/Source/Effects/sampleratereducer.cpp".}
{.compile: "DaisySP/Source/Effects/tremolo.cpp".}
{.compile: "DaisySP/Source/Effects/wavefolder.cpp".}
{.compile: "DaisySP/Source/Filters/ladder.cpp".}
{.compile: "DaisySP/Source/Filters/svf.cpp".}
{.compile: "DaisySP/Source/Filters/soap.cpp".}
{.compile: "DaisySP/Source/Noise/clockednoise.cpp".}
{.compile: "DaisySP/Source/Noise/grainlet.cpp".}
{.compile: "DaisySP/Source/Noise/particle.cpp".}
{.compile: "DaisySP/Source/PhysicalModeling/drip.cpp".}
{.compile: "DaisySP/Source/PhysicalModeling/modalvoice.cpp".}
{.compile: "DaisySP/Source/PhysicalModeling/resonator.cpp".}
{.compile: "DaisySP/Source/PhysicalModeling/KarplusString.cpp".}
{.compile: "DaisySP/Source/PhysicalModeling/stringvoice.cpp".}
{.compile: "DaisySP/Source/Sampling/granularplayer.cpp".}
{.compile: "DaisySP/Source/Synthesis/fm2.cpp".}
{.compile: "DaisySP/Source/Synthesis/formantosc.cpp".}
{.compile: "DaisySP/Source/Synthesis/oscillator.cpp".}
{.compile: "DaisySP/Source/Synthesis/oscillatorbank.cpp".}
{.compile: "DaisySP/Source/Synthesis/variablesawosc.cpp".}
{.compile: "DaisySP/Source/Synthesis/variableshapeosc.cpp".}
{.compile: "DaisySP/Source/Synthesis/vosim.cpp".}
{.compile: "DaisySP/Source/Synthesis/zoscillator.cpp".}
{.compile: "DaisySP/Source/Utility/dcblock.cpp".}
{.compile: "DaisySP/Source/Utility/metro.cpp".}

{.passc: "-I" & currentSourcePath().splitPath().head & "/DaisySP/Source".}
{.passc: "-I" & currentSourcePath().splitPath().head & "/DaisySP/Source/Utility".}

# Control Modules
type
  AdEnv* {.importcpp: "daisysp::AdEnv", header: "Control/adenv.h".} = object

proc init*(self: var AdEnv, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var AdEnv): cfloat {.importcpp: "Process".}
proc trigger*(self: var AdEnv) {.importcpp: "Trigger".}
proc setTime*(self: var AdEnv, attackTime: cfloat, decayTime: cfloat) {.importcpp: "SetTime".}
proc setMin*(self: var AdEnv, min: cfloat) {.importcpp: "SetMin".}
proc setMax*(self: var AdEnv, max: cfloat) {.importcpp: "SetMax".}
proc setCurve*(self: var AdEnv, curve: cfloat) {.importcpp: "SetCurve".}
proc isRunning*(self: var AdEnv): bool {.importcpp: "IsRunning".}

const
  ADSR_SEG_IDLE* = 0
  ADSR_SEG_ATTACK* = 1
  ADSR_SEG_DECAY* = 2
  ADSR_SEG_RELEASE* = 4

type
  Adsr* {.importcpp: "daisysp::Adsr", header: "Control/adsr.h".} = object

proc init*(self: var Adsr, sampleRate: cfloat, blockSize: cint = 1) {.importcpp: "Init".}
proc process*(self: var Adsr, gate: bool): cfloat {.importcpp: "Process".}
proc retrigger*(self: var Adsr, hard: bool) {.importcpp: "Retrigger".}
proc setTime*(self: var Adsr, seg: cint, time: cfloat) {.importcpp: "Init".}
proc setAttackTime*(self: var Adsr, timeInS: cfloat, shape: cfloat = 0.0) {.importcpp: "SetAttackTime".}
proc setDecayTime*(self: var Adsr, timeInS: cfloat) {.importcpp: "SetDecayTime".}
proc setReleaseTime*(self: var Adsr, timeInS: cfloat) {.importcpp: "SetReleaseTime".}
proc setSustainLevel*(self: var Adsr, susLevel: cfloat) {.importcpp: "SetSustainLevel".}
proc getCurrentSegment*(self: var Adsr): uint8 {.importcpp: "GetCurrentSegment".}
proc isRunning*(self: var Adsr): bool {.importcpp: "IsRunning".}

type
  Phasor* {.importcpp: "daisysp::Phasor", header: "Control/phasor.h".} = object

proc init*(self: var Phasor, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Phasor): cfloat {.importcpp: "Process".}
proc setFreq*(self: var Phasor, freq: cfloat) {.importcpp: "SetFreq".}

# Drum Modules
type
  AnalogBassDrum* {.importcpp: "daisysp::AnalogBassDrum", header: "Drums/analogbassdrum.h".} = object

proc init*(self: var AnalogBassDrum, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var AnalogBassDrum, trigger: bool): cfloat {.importcpp: "Process".}
proc setFreq*(self: var AnalogBassDrum, f0: cfloat) {.importcpp: "SetFreq".}
proc setTone*(self: var AnalogBassDrum, tone: cfloat) {.importcpp: "SetTone".}
proc setDecay*(self: var AnalogBassDrum, decay: cfloat) {.importcpp: "SetDecay".}
proc setAttackFmAmount*(self: var AnalogBassDrum, attackFmAmount: cfloat) {.importcpp: "SetAttackFmAmount".}
proc setSelfFmAmount*(self: var AnalogBassDrum, selfFmAmount: cfloat) {.importcpp: "SetSelfFmAmount".}

type
  AnalogSnareDrum* {.importcpp: "daisysp::AnalogSnareDrum", header: "Drums/analogsnaredrum.h".} = object

proc init*(self: var AnalogSnareDrum, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var AnalogSnareDrum, trigger: bool): cfloat {.importcpp: "Process".}
proc setFreq*(self: var AnalogSnareDrum, f0: cfloat) {.importcpp: "SetFreq".}
proc setTone*(self: var AnalogSnareDrum, tone: cfloat) {.importcpp: "SetTone".}
proc setDecay*(self: var AnalogSnareDrum, decay: cfloat) {.importcpp: "SetDecay".}
proc setSnappy*(self: var AnalogSnareDrum, snappy: cfloat) {.importcpp: "SetSnappy".}

type
  HiHat* {.importcpp: "daisysp::HiHat<>", header: "Drums/hihat.h".} = object
    ## Hi-hat synthesizer (uses default SquareNoise metallic source)

proc init*(self: var HiHat, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var HiHat, trigger: bool): cfloat {.importcpp: "Process".}
proc setFreq*(self: var HiHat, f0: cfloat) {.importcpp: "SetFreq".}
proc setTone*(self: var HiHat, tone: cfloat) {.importcpp: "SetTone".}
proc setDecay*(self: var HiHat, decay: cfloat) {.importcpp: "SetDecay".}
proc setNoisiness*(self: var HiHat, noisiness: cfloat) {.importcpp: "SetNoisiness".}

type
  SynthBassDrum* {.importcpp: "daisysp::SynthBassDrum", header: "Drums/synthbassdrum.h".} = object

proc init*(self: var SynthBassDrum, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var SynthBassDrum, trigger: bool): cfloat {.importcpp: "Process".}
proc setFreq*(self: var SynthBassDrum, f0: cfloat) {.importcpp: "SetFreq".}
proc setDirt*(self: var SynthBassDrum, dirt: cfloat) {.importcpp: "SetDirt".}
proc setDecay*(self: var SynthBassDrum, decay: cfloat) {.importcpp: "SetDecay".}

type
  SyntheticSnareDrum* {.importcpp: "daisysp::SyntheticSnareDrum", header: "Drums/synthsnaredrum.h".} = object

proc init*(self: var SyntheticSnareDrum, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var SyntheticSnareDrum, trigger: bool): cfloat {.importcpp: "Process".}
proc setFreq*(self: var SyntheticSnareDrum, f0: cfloat) {.importcpp: "SetFreq".}
proc setFmAmount*(self: var SyntheticSnareDrum, fmAmount: cfloat) {.importcpp: "SetFmAmount".}
proc setDecay*(self: var SyntheticSnareDrum, decay: cfloat) {.importcpp: "SetDecay".}
proc setSnappy*(self: var SyntheticSnareDrum, snappy: cfloat) {.importcpp: "SetSnappy".}

# Dynamics Modules
const
  CROSSFADE_LIN* = 0
  CROSSFADE_CPOW* = 1
  CROSSFADE_LOG* = 2
  CROSSFADE_EXP* = 3

type
  CrossFade* {.importcpp: "daisysp::CrossFade", header: "Dynamics/crossfade.h".} = object

proc init*(self: var CrossFade, curveType: cint) {.importcpp: "Init".}
proc process*(self: var CrossFade, in1: var cfloat, in2: var cfloat): cfloat {.importcpp: "Process".}
proc setPos*(self: var CrossFade, pos: cfloat) {.importcpp: "SetPos".}
proc getCurve*(self: var CrossFade): cint {.importcpp: "GetCurve".}

type
  Limiter* {.importcpp: "daisysp::Limiter", header: "Dynamics/limiter.h".} = object

proc init*(self: var Limiter) {.importcpp: "Init".}
proc processBlock*(self: var Limiter, data: ptr cfloat, size: csize_t, preGain: cfloat) {.importcpp: "ProcessBlock".}


# Effects Modules
type
  Autowah* {.importcpp: "daisysp::Autowah", header: "Effects/autowah.h".} = object

proc init*(self: var Autowah, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Autowah, input: cfloat): cfloat {.importcpp: "Process".}
proc setLevel*(self: var Autowah, level: cfloat) {.importcpp: "SetLevel".}
proc setWah*(self: var Autowah, wah: cfloat) {.importcpp: "SetWah".}
proc setDryWet*(self: var Autowah, drywet: cfloat) {.importcpp: "SetDryWet".}

type
  Chorus* {.importcpp: "daisysp::Chorus", header: "Effects/chorus.h".} = object

proc init*(self: var Chorus, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Chorus, input: cfloat): cfloat {.importcpp: "Process".}
proc setLfoDepth*(self: var Chorus, depth: cfloat) {.importcpp: "SetLfoDepth".}
proc setLfoFreq*(self: var Chorus, freq: cfloat) {.importcpp: "SetLfoFreq".}
proc setDelay*(self: var Chorus, delay: cfloat) {.importcpp: "SetDelay".}
proc setFeedback*(self: var Chorus, feedback: cfloat) {.importcpp: "SetFeedback".}

type
  Decimator* {.importcpp: "daisysp::Decimator", header: "Effects/decimator.h".} = object

proc init*(self: var Decimator) {.importcpp: "Init".}
proc process*(self: var Decimator, input: cfloat): cfloat {.importcpp: "Process".}
proc setDownsampleFactor*(self: var Decimator, downsampleFactor: cfloat) {.importcpp: "SetDownsampleFactor".}
proc setBitcrushFactor*(self: var Decimator, bitcrushFactor: cfloat) {.importcpp: "SetBitcrushFactor".}
proc setBitsToPreserve*(self: var Decimator, bits: cfloat) {.importcpp: "SetBitsToPreserve".}

type
  Flanger* {.importcpp: "daisysp::Flanger", header: "Effects/flanger.h".} = object

proc init*(self: var Flanger, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Flanger, input: cfloat): cfloat {.importcpp: "Process".}
proc setFeedback*(self: var Flanger, feedback: cfloat) {.importcpp: "SetFeedback".}
proc setLfoDepth*(self: var Flanger, depth: cfloat) {.importcpp: "SetLfoDepth".}
proc setLfoFreq*(self: var Flanger, freq: cfloat) {.importcpp: "SetLfoFreq".}
proc setDelay*(self: var Flanger, delay: cfloat) {.importcpp: "SetDelay".}

type
  Overdrive* {.importcpp: "daisysp::Overdrive", header: "Effects/overdrive.h".} = object

proc init*(self: var Overdrive) {.importcpp: "Init".}
proc process*(self: var Overdrive, input: cfloat): cfloat {.importcpp: "Process".}
proc setDrive*(self: var Overdrive, drive: cfloat) {.importcpp: "SetDrive".}

type
  PitchShifter* {.importcpp: "daisysp::PitchShifter", header: "Effects/pitchshifter.h".} = object

proc init*(self: var PitchShifter, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var PitchShifter, input: cfloat): cfloat {.importcpp: "Process".}
proc setTransposition*(self: var PitchShifter, transpose: cfloat) {.importcpp: "SetTransposition".}
proc setDelSize*(self: var PitchShifter, size: csize_t) {.importcpp: "SetDelSize".}
proc setFun*(self: var PitchShifter, fun: cfloat) {.importcpp: "SetFun".}

type
  Phaser* {.importcpp: "daisysp::Phaser", header: "Effects/phaser.h".} = object

proc init*(self: var Phaser, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Phaser, input: cfloat): cfloat {.importcpp: "Process".}
proc setLfoDepth*(self: var Phaser, depth: cfloat) {.importcpp: "SetLfoDepth".}
proc setLfoFreq*(self: var Phaser, lfoFreq: cfloat) {.importcpp: "SetLfoFreq".}
proc setFeedback*(self: var Phaser, feedback: cfloat) {.importcpp: "SetFeedback".}
proc setPoles*(self: var Phaser, poles: cint) {.importcpp: "SetPoles".}

type
  SampleRateReducer* {.importcpp: "daisysp::SampleRateReducer", header: "Effects/sampleratereducer.h".} = object

proc init*(self: var SampleRateReducer) {.importcpp: "Init".}
proc process*(self: var SampleRateReducer, input: cfloat): cfloat {.importcpp: "Process".}
proc setFreq*(self: var SampleRateReducer, frequency: cfloat) {.importcpp: "SetFreq".}

type
  Tremolo* {.importcpp: "daisysp::Tremolo", header: "Effects/tremolo.h".} = object

proc init*(self: var Tremolo, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Tremolo, input: cfloat): cfloat {.importcpp: "Process".}
proc setFreq*(self: var Tremolo, freq: cfloat) {.importcpp: "SetFreq".}
proc setWaveform*(self: var Tremolo, wf: uint8) {.importcpp: "SetWaveform".}
proc setDepth*(self: var Tremolo, depth: cfloat) {.importcpp: "SetDepth".}

type
  Wavefolder* {.importcpp: "daisysp::Wavefolder", header: "Effects/wavefolder.h".} = object

proc init*(self: var Wavefolder) {.importcpp: "Init".}
proc process*(self: var Wavefolder, input: cfloat): cfloat {.importcpp: "Process".}
proc setGain*(self: var Wavefolder, gain: cfloat) {.importcpp: "SetGain".}

# Filter Modules
type
  Fir* {.importcpp: "daisysp::FIR", header: "Filters/fir.h".} = object

proc init*(self: var Fir, irBuffer: ptr cfloat, irLen: csize_t) {.importcpp: "Init".}
proc process*(self: var Fir, input: cfloat): cfloat {.importcpp: "Process".}
proc setIR*(self: var Fir, irBuffer: ptr cfloat, irLen: csize_t) {.importcpp: "SetIR".}

type
  LadderFilter* {.importcpp: "daisysp::LadderFilter", header: "Filters/ladder.h".} = object

proc init*(self: var LadderFilter, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var LadderFilter, input: cfloat): cfloat {.importcpp: "Process".}
proc setFreq*(self: var LadderFilter, freq: cfloat) {.importcpp: "SetFreq".}
proc setRes*(self: var LadderFilter, res: cfloat) {.importcpp: "SetRes".}

type
  OnePole* {.importcpp: "daisysp::OnePole", header: "Filters/onepole.h".} = object

proc init*(self: var OnePole) {.importcpp: "Init".}
proc process*(self: var OnePole, input: cfloat): cfloat {.importcpp: "Process".}
proc setFrequency*(self: var OnePole, freq: cfloat) {.importcpp: "SetFrequency".}
proc getFrequency*(self: var OnePole): cfloat {.importcpp: "GetFrequency".}

const
  SVF_LOW* = 0
  SVF_BAND* = 1
  SVF_HIGH* = 2
  SVF_NOTCH* = 3
  SVF_PEAK* = 4

type
  Svf* {.importcpp: "daisysp::Svf", header: "Filters/svf.h".} = object

proc init*(self: var Svf, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Svf, input: cfloat) {.importcpp: "Process".}
proc setFreq*(self: var Svf, f: cfloat) {.importcpp: "SetFreq".}
proc setRes*(self: var Svf, r: cfloat) {.importcpp: "SetRes".}
proc setDrive*(self: var Svf, d: cfloat) {.importcpp: "SetDrive".}
proc low*(self: var Svf): cfloat {.importcpp: "Low".}
proc high*(self: var Svf): cfloat {.importcpp: "High".}
proc band*(self: var Svf): cfloat {.importcpp: "Band".}
proc notch*(self: var Svf): cfloat {.importcpp: "Notch".}
proc peak*(self: var Svf): cfloat {.importcpp: "Peak".}

type
  Soap* {.importcpp: "daisysp::Soap", header: "Filters/soap.h".} = object

proc init*(self: var Soap, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Soap, input: cfloat): cfloat {.importcpp: "Process".}
proc setFrequency*(self: var Soap, freq: cfloat) {.importcpp: "SetFrequency".}

# Noise Modules
type
  ClockedNoise* {.importcpp: "daisysp::ClockedNoise", header: "Noise/clockednoise.h".} = object

proc init*(self: var ClockedNoise, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var ClockedNoise): cfloat {.importcpp: "Process".}
proc setFreq*(self: var ClockedNoise, freq: cfloat) {.importcpp: "SetFreq".}
proc sync*(self: var ClockedNoise) {.importcpp: "Sync".}

type
  Dust* {.importcpp: "daisysp::Dust", header: "Noise/dust.h".} = object

proc init*(self: var Dust) {.importcpp: "Init".}
proc process*(self: var Dust): cfloat {.importcpp: "Process".}
proc setDensity*(self: var Dust, density: cfloat) {.importcpp: "SetDensity".}
proc getDensity*(self: var Dust): cfloat {.importcpp: "GetDensity".}

type
  FractalNoise* {.importcpp: "daisysp::FractalRandomGenerator", header: "Noise/fractal_noise.h".} = object

proc init*(self: var FractalNoise, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var FractalNoise): cfloat {.importcpp: "Process".}
proc setFreq*(self: var FractalNoise, freq: cfloat) {.importcpp: "SetFreq".}
proc setColor*(self: var FractalNoise, color: cfloat) {.importcpp: "SetColor".}

type
  Grainlet* {.importcpp: "daisysp::Grainlet", header: "Noise/grainlet.h".} = object

proc init*(self: var Grainlet, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Grainlet): cfloat {.importcpp: "Process".}
proc setFreq*(self: var Grainlet, freq: cfloat) {.importcpp: "SetFreq".}
proc setFormantFreq*(self: var Grainlet, formantFreq: cfloat) {.importcpp: "SetFormantFreq".}
proc setShape*(self: var Grainlet, shape: cfloat) {.importcpp: "SetShape".}
proc setBleed*(self: var Grainlet, bleed: cfloat) {.importcpp: "SetBleed".}

type
  Particle* {.importcpp: "daisysp::Particle", header: "Noise/particle.h".} = object

proc init*(self: var Particle, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Particle): cfloat {.importcpp: "Process".}
proc setFreq*(self: var Particle, freq: cfloat) {.importcpp: "SetFreq".}
proc setSpread*(self: var Particle, spread: cfloat) {.importcpp: "SetSpread".}
proc setDensity*(self: var Particle, density: cfloat) {.importcpp: "SetDensity".}
proc setGain*(self: var Particle, gain: cfloat) {.importcpp: "SetGain".}

type
  WhiteNoise* {.importcpp: "daisysp::WhiteNoise", header: "Noise/whitenoise.h".} = object

proc init*(self: var WhiteNoise) {.importcpp: "Init".}
proc process*(self: var WhiteNoise): cfloat {.importcpp: "Process".}
proc setAmp*(self: var WhiteNoise, amp: cfloat) {.importcpp: "SetAmp".}
proc getAmp*(self: var WhiteNoise): cfloat {.importcpp: "GetAmp".}

# Physical Modeling Modules
type
  Drip* {.importcpp: "daisysp::Drip", header: "PhysicalModeling/drip.h".} = object

proc init*(self: var Drip, sampleRate: cfloat, dettack: cfloat) {.importcpp: "Init".}
proc process*(self: var Drip, trig: bool): cfloat {.importcpp: "Process".}

type
  KarplusString* {.importcpp: "daisysp::String", header: "PhysicalModeling/KarplusString.h".} = object

proc init*(self: var KarplusString, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var KarplusString, inSig: cfloat): cfloat {.importcpp: "Process".}
proc reset*(self: var KarplusString) {.importcpp: "Reset".}
proc setFreq*(self: var KarplusString, freq: cfloat) {.importcpp: "SetFreq".}
proc setDamping*(self: var KarplusString, damping: cfloat) {.importcpp: "SetDamping".}
proc setNonLinearity*(self: var KarplusString, nlAmount: cfloat) {.importcpp: "SetNonLinearity".}
proc setBrightness*(self: var KarplusString, brightness: cfloat) {.importcpp: "SetBrightness".}

type
  ModalVoice* {.importcpp: "daisysp::ModalVoice", header: "PhysicalModeling/modalvoice.h".} = object

proc init*(self: var ModalVoice, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var ModalVoice): cfloat {.importcpp: "Process".}
proc trig*(self: var ModalVoice) {.importcpp: "Trig".}
proc setFreq*(self: var ModalVoice, freq: cfloat) {.importcpp: "SetFreq".}
proc setAccent*(self: var ModalVoice, accent: cfloat) {.importcpp: "SetAccent".}
proc setStructure*(self: var ModalVoice, structure: cfloat) {.importcpp: "SetStructure".}
proc setBrightness*(self: var ModalVoice, brightness: cfloat) {.importcpp: "SetBrightness".}
proc setDamping*(self: var ModalVoice, damping: cfloat) {.importcpp: "SetDamping".}
proc setAuxGainMix*(self: var ModalVoice, gain: cfloat) {.importcpp: "SetAuxGainMix".}
proc auxProcess*(self: var ModalVoice): cfloat {.importcpp: "AuxProcess".}
proc setSustain*(self: var ModalVoice, sustain: bool) {.importcpp: "SetSustain".}

type
  Resonator* {.importcpp: "daisysp::Resonator", header: "PhysicalModeling/resonator.h".} = object

proc init*(self: var Resonator, position: cfloat, resolution: cint, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Resonator, sig: cfloat): cfloat {.importcpp: "Process".}
proc setFreq*(self: var Resonator, freq: cfloat) {.importcpp: "SetFreq".}
proc setStructure*(self: var Resonator, structure: cfloat) {.importcpp: "SetStructure".}
proc setBrightness*(self: var Resonator, brightness: cfloat) {.importcpp: "SetBrightness".}
proc setDamping*(self: var Resonator, damping: cfloat) {.importcpp: "SetDamping".}

type
  StringVoice* {.importcpp: "daisysp::StringVoice", header: "PhysicalModeling/stringvoice.h".} = object

proc init*(self: var StringVoice, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var StringVoice, trigger: bool = false): cfloat {.importcpp: "Process".}
proc setFreq*(self: var StringVoice, freq: cfloat) {.importcpp: "SetFreq".}
proc setAccent*(self: var StringVoice, accent: cfloat) {.importcpp: "SetAccent".}
proc setStructure*(self: var StringVoice, structure: cfloat) {.importcpp: "SetStructure".}
proc setBrightness*(self: var StringVoice, brightness: cfloat) {.importcpp: "SetBrightness".}
proc setDamping*(self: var StringVoice, damping: cfloat) {.importcpp: "SetDamping".}


# Sampling Modules
type
  GranularPlayer* {.importcpp: "daisysp::GranularPlayer", header: "Sampling/granularplayer.h".} = object

proc init*(self: var GranularPlayer, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var GranularPlayer): cfloat {.importcpp: "Process".}
proc setSample*(self: var GranularPlayer, data: ptr cfloat, length: csize_t) {.importcpp: "SetSample".}
proc setFreq*(self: var GranularPlayer, freq: cfloat) {.importcpp: "SetFreq".}
proc setGrainSize*(self: var GranularPlayer, size: cfloat) {.importcpp: "SetGrainSize".}
proc setGrainDensity*(self: var GranularPlayer, density: cfloat) {.importcpp: "SetGrainDensity".}
proc setPlaybackPosition*(self: var GranularPlayer, pos: cfloat) {.importcpp: "SetPlaybackPosition".}

# Synthesis Modules
type
  Fm2* {.importcpp: "daisysp::Fm2", header: "Synthesis/fm2.h".} = object

proc init*(self: var Fm2, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Fm2): cfloat {.importcpp: "Process".}
proc reset*(self: var Fm2) {.importcpp: "Reset".}
proc setFrequency*(self: var Fm2, freq: cfloat) {.importcpp: "SetFrequency".}
proc setRatio*(self: var Fm2, ratio: cfloat) {.importcpp: "SetRatio".}
proc setIndex*(self: var Fm2, idx: cfloat) {.importcpp: "SetIndex".}

type
  FormantOsc* {.importcpp: "daisysp::FormantOscillator", header: "Synthesis/formantosc.h".} = object

proc init*(self: var FormantOsc, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var FormantOsc): cfloat {.importcpp: "Process".}
proc setFormantFreq*(self: var FormantOsc, freq: cfloat) {.importcpp: "SetFormantFreq".}
proc setCarrierFreq*(self: var FormantOsc, freq: cfloat) {.importcpp: "SetCarrierFreq".}
proc setPhaseShift*(self: var FormantOsc, ps: cfloat) {.importcpp: "SetPhaseShift".}

type
  HarmonicOsc* {.importcpp: "daisysp::HarmonicOscillator", header: "Synthesis/harmonic_osc.h".} = object

proc init*(self: var HarmonicOsc, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var HarmonicOsc): cfloat {.importcpp: "Process".}
proc setFirstHarmIdx*(self: var HarmonicOsc, idx: cfloat) {.importcpp: "SetFirstHarmIdx".}
proc setAmp*(self: var HarmonicOsc, amp: cfloat) {.importcpp: "SetAmp".}
proc setFreq*(self: var HarmonicOsc, freq: cfloat) {.importcpp: "SetFreq".}

const
  WAVE_SIN* = 0
  WAVE_TRI* = 1
  WAVE_SAW* = 2
  WAVE_RAMP* = 3
  WAVE_SQUARE* = 4
  WAVE_POLYBLEP_TRI* = 5
  WAVE_POLYBLEP_SAW* = 6
  WAVE_POLYBLEP_SQUARE* = 7

type
  Oscillator* {.importcpp: "daisysp::Oscillator", header: "Synthesis/oscillator.h".} = object

proc init*(self: var Oscillator, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Oscillator): cfloat {.importcpp: "Process".}
proc setFreq*(self: var Oscillator, freq: cfloat) {.importcpp: "SetFreq".}
proc setAmp*(self: var Oscillator, amp: cfloat) {.importcpp: "SetAmp".}
proc setWaveform*(self: var Oscillator, wf: uint8) {.importcpp: "SetWaveform".}
proc setPw*(self: var Oscillator, pw: cfloat) {.importcpp: "SetPw".}
proc reset*(self: var Oscillator, phase: cfloat = 0.0) {.importcpp: "Reset".}
proc isEOR*(self: var Oscillator): bool {.importcpp: "IsEOR".}
proc isEOC*(self: var Oscillator): bool {.importcpp: "IsEOC".}
proc isRising*(self: var Oscillator): bool {.importcpp: "IsRising".}
proc isFalling*(self: var Oscillator): bool {.importcpp: "IsFalling".}

type
  OscillatorBank* {.importcpp: "daisysp::OscillatorBank", header: "Synthesis/oscillatorbank.h".} = object

proc init*(self: var OscillatorBank, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var OscillatorBank): cfloat {.importcpp: "Process".}
proc setFreq*(self: var OscillatorBank, freq: cfloat) {.importcpp: "SetFreq".}
proc setAmplitudes*(self: var OscillatorBank, amplitudes: ptr cfloat) {.importcpp: "SetAmplitudes".}
proc setSingleAmp*(self: var OscillatorBank, amp: cfloat, idx: csize_t) {.importcpp: "SetSingleAmp".}
proc setGain*(self: var OscillatorBank, gain: cfloat) {.importcpp: "SetGain".}

type
  VariableSawOsc* {.importcpp: "daisysp::VariableSawOscillator", header: "Synthesis/variablesawosc.h".} = object

proc init*(self: var VariableSawOsc, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var VariableSawOsc): cfloat {.importcpp: "Process".}
proc setFreq*(self: var VariableSawOsc, freq: cfloat) {.importcpp: "SetFreq".}
proc setPW*(self: var VariableSawOsc, pw: cfloat) {.importcpp: "SetPW".}
proc setWaveshape*(self: var VariableSawOsc, waveshape: cfloat) {.importcpp: "SetWaveshape".}

type
  VariableShapeOsc* {.importcpp: "daisysp::VariableShapeOscillator", header: "Synthesis/variableshapeosc.h".} = object

proc init*(self: var VariableShapeOsc, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var VariableShapeOsc): cfloat {.importcpp: "Process".}
proc setFreq*(self: var VariableShapeOsc, freq: cfloat) {.importcpp: "SetFreq".}
proc setPW*(self: var VariableShapeOsc, pw: cfloat) {.importcpp: "SetPW".}
proc setWaveshape*(self: var VariableShapeOsc, waveshape: cfloat) {.importcpp: "SetWaveshape".}
proc setSync*(self: var VariableShapeOsc, sync: bool) {.importcpp: "SetSync".}
proc setSyncFreq*(self: var VariableShapeOsc, freq: cfloat) {.importcpp: "SetSyncFreq".}

type
  Vosim* {.importcpp: "daisysp::VosimOscillator", header: "Synthesis/vosim.h".} = object

proc init*(self: var Vosim, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Vosim): cfloat {.importcpp: "Process".}
proc setForm1Freq*(self: var Vosim, freq: cfloat) {.importcpp: "SetForm1Freq".}
proc setForm2Freq*(self: var Vosim, freq: cfloat) {.importcpp: "SetForm2Freq".}
proc setFreq*(self: var Vosim, freq: cfloat) {.importcpp: "SetFreq".}

type
  ZOscillator* {.importcpp: "daisysp::ZOscillator", header: "Synthesis/zoscillator.h".} = object

proc init*(self: var ZOscillator, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var ZOscillator): cfloat {.importcpp: "Process".}
proc setFreq*(self: var ZOscillator, freq: cfloat) {.importcpp: "SetFreq".}
proc setFormantFreq*(self: var ZOscillator, freq: cfloat) {.importcpp: "SetFormantFreq".}
proc setShape*(self: var ZOscillator, shape: cfloat) {.importcpp: "SetShape".}
proc setMode*(self: var ZOscillator, mode: cfloat) {.importcpp: "SetMode".}

# Utility Modules
type
  DcBlock* {.importcpp: "daisysp::DcBlock", header: "Utility/dcblock.h".} = object

proc init*(self: var DcBlock, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var DcBlock, input: cfloat): cfloat {.importcpp: "Process".}

# DelayLine is a template class - provide concrete instantiations
type
  DelayLineFloat* {.importcpp: "daisysp::DelayLine<float, 48000>", header: "Utility/delayline.h".} = object
    ## DelayLine with float type, 48000 samples max (1 second at 48kHz)

proc init*(self: var DelayLineFloat) {.importcpp: "Init".}
proc reset*(self: var DelayLineFloat) {.importcpp: "Reset".}
proc write*(self: var DelayLineFloat, sample: cfloat) {.importcpp: "Write".}
proc read*(self: var DelayLineFloat): cfloat {.importcpp: "Read".}
proc readWithDelay*(self: var DelayLineFloat, delay: cfloat): cfloat {.importcpp: "Read".}
proc readHermite*(self: var DelayLineFloat, delay: cfloat): cfloat {.importcpp: "ReadHermite".}
proc setDelay*(self: var DelayLineFloat, delay: csize_t) {.importcpp: "SetDelay".}
proc setDelayFloat*(self: var DelayLineFloat, delay: cfloat) {.importcpp: "SetDelay".}

# Looper Mode enum (C++ enum class)
type
  LooperMode* {.importcpp: "daisysp::Looper::Mode", header: "Utility/looper.h", pure, size: sizeof(cint).} = enum
    NORMAL = 0
    ONETIME_DUB = 1
    REPLACE = 2
    FRIPPERTRONICS = 3

type
  Looper* {.importcpp: "daisysp::Looper", header: "Utility/looper.h".} = object

proc init*(self: var Looper, buffer: ptr cfloat, size: csize_t) {.importcpp: "Init".}
proc process*(self: var Looper, input: cfloat): cfloat {.importcpp: "Process".}
proc trigRecord*(self: var Looper) {.importcpp: "TrigRecord".}
proc clear*(self: var Looper) {.importcpp: "Clear".}
proc setMode*(self: var Looper, mode: LooperMode) {.importcpp: "SetMode".}
proc setHalfSpeed*(self: var Looper, halfSpeed: bool) {.importcpp: "SetHalfSpeed".}
proc setReverse*(self: var Looper, reverse: bool) {.importcpp: "SetReverse".}
proc incrementPosition*(self: var Looper, amount: cfloat) {.importcpp: "IncrementPosition".}
proc setPosition*(self: var Looper, pos: cfloat) {.importcpp: "SetPosition".}
proc recording*(self: var Looper): bool {.importcpp: "Recording".}
proc getPosition*(self: var Looper): cfloat {.importcpp: "GetPosition".}
proc getLength*(self: var Looper): cfloat {.importcpp: "GetLength".}
proc getCurrentSize*(self: var Looper): csize_t {.importcpp: "GetCurrentSize".}

type
  Metro* {.importcpp: "daisysp::Metro", header: "Utility/metro.h".} = object

proc init*(self: var Metro, freq: cfloat, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Metro): uint8 {.importcpp: "Process".}
proc setFreq*(self: var Metro, freq: cfloat) {.importcpp: "SetFreq".}
proc reset*(self: var Metro) {.importcpp: "Reset".}

type
  MayTrig* {.importcpp: "daisysp::Maytrig", header: "Utility/maytrig.h".} = object

proc init*(self: var MayTrig, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var MayTrig): uint8 {.importcpp: "Process".}
proc setProbability*(self: var MayTrig, prob: cfloat) {.importcpp: "SetProbability".}

type
  SampleHold* {.importcpp: "daisysp::SampleHold", header: "Utility/samplehold.h".} = object
    ## Header-only template - no Init() method

proc process*(self: var SampleHold, trigger: bool, input: cfloat): cfloat {.importcpp: "Process".}

type
  SmoothRandom* {.importcpp: "daisysp::SmoothRandomGenerator", header: "Utility/smooth_random.h".} = object

proc init*(self: var SmoothRandom, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var SmoothRandom): cfloat {.importcpp: "Process".}
proc setFreq*(self: var SmoothRandom, freq: cfloat) {.importcpp: "SetFreq".}

# =============================================================================
# DSP Utility Functions from Utility/dsp.h
# =============================================================================

# Math utilities
proc fclamp*(input: cfloat, min: cfloat, max: cfloat): cfloat {.importcpp: "daisysp::fclamp(@)", header: "Utility/dsp.h".}
  ## Clamp input between min and max

proc fastpower*(f: cfloat, n: cint): cfloat {.importcpp: "daisysp::fastpower(@)", header: "Utility/dsp.h".}
  ## Fast floating point exponentiation

proc fastroot*(f: cfloat, n: cint): cfloat {.importcpp: "daisysp::fastroot(@)", header: "Utility/dsp.h".}
  ## Fast floating point nth root

proc fastmod1f*(x: cfloat): cfloat {.importcpp: "daisysp::fastmod1f(@)", header: "Utility/dsp.h".}
  ## Fast modulo 1.0

proc pow10f*(f: cfloat): cfloat {.importcpp: "daisysp::pow10f(@)", header: "Utility/dsp.h".}
  ## Fast power of 10

proc fastlog2f*(f: cfloat): cfloat {.importcpp: "daisysp::fastlog2f(@)", header: "Utility/dsp.h".}
  ## Fast log base 2

proc fastlog10f*(f: cfloat): cfloat {.importcpp: "daisysp::fastlog10f(@)", header: "Utility/dsp.h".}
  ## Fast log base 10

# Musical utilities
proc mtof*(midiNote: cfloat): cfloat {.importcpp: "daisysp::mtof(@)", header: "Utility/dsp.h".}
  ## MIDI note to frequency conversion


# Signal processing utilities
proc fonepole*(output: var cfloat, input: cfloat, coeff: cfloat) {.importcpp: "daisysp::fonepole(@)", header: "Utility/dsp.h".}
  ## One-pole filter (in-place)

proc softLimit*(x: cfloat): cfloat {.importcpp: "daisysp::SoftLimit(@)", header: "Utility/dsp.h".}
  ## Soft limiter

proc softClip*(x: cfloat): cfloat {.importcpp: "daisysp::SoftClip(@)", header: "Utility/dsp.h".}
  ## Soft clipper

proc softSaturate*(input: cfloat, thresh: cfloat): cfloat {.importcpp: "daisysp::soft_saturate(@)", header: "Utility/dsp.h".}
  ## Soft saturation with threshold

# PolyBLEP antialiasing functions
proc thisBlepSample*(t: cfloat): cfloat {.importcpp: "daisysp::ThisBlepSample(@)", header: "Utility/dsp.h".}
  ## PolyBLEP residual at current sample

proc nextBlepSample*(t: cfloat): cfloat {.importcpp: "daisysp::NextBlepSample(@)", header: "Utility/dsp.h".}
  ## PolyBLEP residual at next sample

proc thisIntegratedBlepSample*(t: cfloat): cfloat {.importcpp: "daisysp::ThisIntegratedBlepSample(@)", header: "Utility/dsp.h".}
  ## Integrated PolyBLEP at current sample

proc nextIntegratedBlepSample*(t: cfloat): cfloat {.importcpp: "daisysp::NextIntegratedBlepSample(@)", header: "Utility/dsp.h".}
  ## Integrated PolyBLEP at next sample

# Utility
proc getNextPower2*(x: uint32): uint32 {.importcpp: "daisysp::get_next_power2(@)", header: "Utility/dsp.h".}
  ## Get next power of 2 greater than or equal to x
