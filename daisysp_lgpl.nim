## DaisySP-LGPL - Nim wrapper for DaisySP LGPL Library
## 
## This module provides Nim bindings to the DaisySP-LGPL library,
## a collection of LGPL-licensed DSP (Digital Signal Processing) modules.
##
## License: LGPL-2.1
##
## Categories:
## - Control: Line
## - Dynamics: Balance, Compressor
## - Effects: Bitcrush, Fold, ReverbSc
## - Filters: AllPass, Atone, Biquad, Comb, Mode, MoogLadder, NlFilt, Tone
## - Physical Modeling: Pluck, PolyPluck
## - Synthesis: BlOsc
## - Utility: Jitter, Port

import os

{.compile: "DaisySP/DaisySP-LGPL/Source/Control/line.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Dynamics/balance.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Dynamics/compressor.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Effects/bitcrush.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Effects/fold.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Effects/reverbsc.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Filters/allpass.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Filters/atone.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Filters/biquad.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Filters/comb.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Filters/mode.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Filters/moogladder.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Filters/nlfilt.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Filters/tone.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/PhysicalModeling/pluck.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Synthesis/blosc.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Utility/jitter.cpp".}
{.compile: "DaisySP/DaisySP-LGPL/Source/Utility/port.cpp".}

{.passc: "-I" & currentSourcePath().splitPath().head & "/DaisySP/DaisySP-LGPL/Source".}
{.passc: "-I" & currentSourcePath().splitPath().head & "/DaisySP/Source".}
{.passc: "-I" & currentSourcePath().splitPath().head & "/DaisySP/Source/Utility".}

# Control Modules
type
  Line* {.importcpp: "daisysp::Line", header: "Control/line.h".} = object

proc init*(self: var Line, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Line, finished: ptr uint8): cfloat {.importcpp: "Process".}
proc start*(self: var Line, start: cfloat, `end`: cfloat, dur: cfloat) {.importcpp: "Start".}

# Dynamics Modules
type
  Balance* {.importcpp: "daisysp::Balance", header: "Dynamics/balance.h".} = object

proc init*(self: var Balance, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Balance, sig: cfloat, comp: cfloat): cfloat {.importcpp: "Process".}
proc setHp*(self: var Balance, freq: cfloat) {.importcpp: "SetHp".}
proc setSmooth*(self: var Balance, smooth: cfloat) {.importcpp: "SetSmooth".}

type
  Compressor* {.importcpp: "daisysp::Compressor", header: "Dynamics/compressor.h".} = object

proc init*(self: var Compressor, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Compressor, input: cfloat): cfloat {.importcpp: "Process".}
proc setThreshold*(self: var Compressor, threshold: cfloat) {.importcpp: "SetThreshold".}
proc setRatio*(self: var Compressor, ratio: cfloat) {.importcpp: "SetRatio".}
proc setAttack*(self: var Compressor, attack: cfloat) {.importcpp: "SetAttack".}
proc setRelease*(self: var Compressor, release: cfloat) {.importcpp: "SetRelease".}
proc setMakeup*(self: var Compressor, makeup: cfloat) {.importcpp: "SetMakeup".}

# Effects Modules
type
  Bitcrush* {.importcpp: "daisysp::Bitcrush", header: "Effects/bitcrush.h".} = object

proc init*(self: var Bitcrush, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Bitcrush, input: cfloat): cfloat {.importcpp: "Process".}
proc setBitDepth*(self: var Bitcrush, bitDepth: cfloat) {.importcpp: "SetBitDepth".}
proc setCrushRate*(self: var Bitcrush, crushRate: cfloat) {.importcpp: "SetCrushRate".}

type
  Fold* {.importcpp: "daisysp::Fold", header: "Effects/fold.h".} = object

proc init*(self: var Fold) {.importcpp: "Init".}
proc process*(self: var Fold, input: cfloat): cfloat {.importcpp: "Process".}
proc setIncrement*(self: var Fold, increment: cfloat) {.importcpp: "SetIncrement".}

type
  ReverbSc* {.importcpp: "daisysp::ReverbSc", header: "Effects/reverbsc.h".} = object

proc init*(self: var ReverbSc, sampleRate: cfloat): cint {.importcpp: "Init".}
proc process*(self: var ReverbSc, in1: cfloat, in2: cfloat, out1: ptr cfloat, out2: ptr cfloat): cint {.importcpp: "Process".}
proc setFeedback*(self: var ReverbSc, fb: cfloat) {.importcpp: "SetFeedback".}
proc setLpFreq*(self: var ReverbSc, freq: cfloat) {.importcpp: "SetLpFreq".}

# Filter Modules
type
  AllPass* {.importcpp: "daisysp::Allpass", header: "Filters/allpass.h".} = object

proc init*(self: var AllPass, sampleRate: cfloat, buffSize: ptr cfloat, maxDelayMs: csize_t) {.importcpp: "Init".}
proc process*(self: var AllPass, input: cfloat): cfloat {.importcpp: "Process".}
proc setFreq*(self: var AllPass, loopTimeMs: cfloat) {.importcpp: "SetFreq".}
proc getFreq*(self: var AllPass): cfloat {.importcpp: "GetFreq".}

type
  Atone* {.importcpp: "daisysp::Atone", header: "Filters/atone.h".} = object

proc init*(self: var Atone, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Atone, input: cfloat): cfloat {.importcpp: "Process".}
proc setFreq*(self: var Atone, freq: cfloat) {.importcpp: "SetFreq".}
proc getFreq*(self: var Atone): cfloat {.importcpp: "GetFreq".}

type
  Biquad* {.importcpp: "daisysp::Biquad", header: "Filters/biquad.h".} = object

proc init*(self: var Biquad, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Biquad, input: cfloat): cfloat {.importcpp: "Process".}
proc setFc*(self: var Biquad, fc: cfloat) {.importcpp: "SetFc".}
proc setQ*(self: var Biquad, q: cfloat) {.importcpp: "SetQ".}
proc setRes*(self: var Biquad, res: cfloat) {.importcpp: "SetRes".}

type
  Comb* {.importcpp: "daisysp::Comb", header: "Filters/comb.h".} = object

proc init*(self: var Comb, sampleRate: cfloat, buff: ptr cfloat, maxDelayMs: csize_t) {.importcpp: "Init".}
proc process*(self: var Comb, input: cfloat): cfloat {.importcpp: "Process".}
proc setFreq*(self: var Comb, loopTimeMs: cfloat) {.importcpp: "SetFreq".}
proc setRevTime*(self: var Comb, revTimeMs: cfloat) {.importcpp: "SetRevTime".}
proc getFreq*(self: var Comb): cfloat {.importcpp: "GetFreq".}

type
  Mode* {.importcpp: "daisysp::Mode", header: "Filters/mode.h".} = object

proc init*(self: var Mode, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Mode, input: cfloat): cfloat {.importcpp: "Process".}
proc clear*(self: var Mode) {.importcpp: "Clear".}
proc setFreq*(self: var Mode, freq: cfloat) {.importcpp: "SetFreq".}
proc setQ*(self: var Mode, q: cfloat) {.importcpp: "SetQ".}

type
  MoogLadder* {.importcpp: "daisysp::MoogLadder", header: "Filters/moogladder.h".} = object

proc init*(self: var MoogLadder, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var MoogLadder, input: cfloat): cfloat {.importcpp: "Process".}
proc setFreq*(self: var MoogLadder, freq: cfloat) {.importcpp: "SetFreq".}
proc setRes*(self: var MoogLadder, res: cfloat) {.importcpp: "SetRes".}

type
  NlFilt* {.importcpp: "daisysp::NlFilt", header: "Filters/nlfilt.h".} = object

proc init*(self: var NlFilt) {.importcpp: "Init".}
proc process*(self: var NlFilt, input: cfloat): cfloat {.importcpp: "Process".}
proc setA*(self: var NlFilt, a: cfloat) {.importcpp: "SetA".}
proc setB*(self: var NlFilt, b: cfloat) {.importcpp: "SetB".}
proc setC*(self: var NlFilt, c: cfloat) {.importcpp: "SetC".}
proc setD*(self: var NlFilt, d: cfloat) {.importcpp: "SetD".}

type
  Tone* {.importcpp: "daisysp::Tone", header: "Filters/tone.h".} = object

proc init*(self: var Tone, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Tone, input: cfloat): cfloat {.importcpp: "Process".}
proc setFreq*(self: var Tone, freq: cfloat) {.importcpp: "SetFreq".}
proc getFreq*(self: var Tone): cfloat {.importcpp: "GetFreq".}

# Physical Modeling Modules
const
  PLUCK_MODE_RECURSIVE* = 0
  PLUCK_MODE_WEIGHTED_AVERAGE* = 1

type
  Pluck* {.importcpp: "daisysp::Pluck", header: "PhysicalModeling/pluck.h".} = object

proc init*(self: var Pluck, sampleRate: cfloat, buf: ptr cfloat, npt: int32, mode: int32) {.importcpp: "Init".}
proc process*(self: var Pluck, trig: var cfloat): cfloat {.importcpp: "Process".}
proc setFreq*(self: var Pluck, freq: cfloat) {.importcpp: "SetFreq".}
proc setDamp*(self: var Pluck, damp: cfloat) {.importcpp: "SetDamp".}
proc setDecay*(self: var Pluck, decay: cfloat) {.importcpp: "SetDecay".}
proc setAmp*(self: var Pluck, amp: cfloat) {.importcpp: "SetAmp".}
proc setMode*(self: var Pluck, mode: int32) {.importcpp: "SetMode".}

type
  PolyPluck* {.importcpp: "daisysp::PolyPluck", header: "PhysicalModeling/PolyPluck.h".} = object

proc init*(self: var PolyPluck, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var PolyPluck, trig: cfloat): cfloat {.importcpp: "Process".}
proc setFreq*(self: var PolyPluck, freq: cfloat) {.importcpp: "SetFreq".}
proc setDecay*(self: var PolyPluck, decay: cfloat) {.importcpp: "SetDecay".}

# Synthesis Modules
type
  BlOsc* {.importcpp: "daisysp::BlOsc", header: "Synthesis/blosc.h".} = object

proc init*(self: var BlOsc, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var BlOsc): cfloat {.importcpp: "Process".}
proc setFreq*(self: var BlOsc, freq: cfloat) {.importcpp: "SetFreq".}
proc setAmp*(self: var BlOsc, amp: cfloat) {.importcpp: "SetAmp".}
proc setWaveform*(self: var BlOsc, wf: cint) {.importcpp: "SetWaveform".}

# Utility Modules
type
  Jitter* {.importcpp: "daisysp::Jitter", header: "Utility/jitter.h".} = object

proc init*(self: var Jitter, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var Jitter): cfloat {.importcpp: "Process".}
proc setAmp*(self: var Jitter, amp: cfloat) {.importcpp: "SetAmp".}
proc setCpsMin*(self: var Jitter, cpsMin: cfloat) {.importcpp: "SetCpsMin".}
proc setCpsMax*(self: var Jitter, cpsMax: cfloat) {.importcpp: "SetCpsMax".}

type
  Port* {.importcpp: "daisysp::Port", header: "Utility/port.h".} = object

proc init*(self: var Port, sampleRate: cfloat, htime: cfloat) {.importcpp: "Init".}
proc process*(self: var Port, input: cfloat): cfloat {.importcpp: "Process".}
proc setHtime*(self: var Port, htime: cfloat) {.importcpp: "SetHtime".}
proc getHtime*(self: var Port): cfloat {.importcpp: "GetHtime".}
