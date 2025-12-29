# DaisySP Nim - Quick Reference

Complete API reference for all 73 modules and 18 utility functions.

## Import Options

```nim
import daisysp          # All modules (LGPL + MIT)
import daisysp_lgpl     # LGPL modules only (18 modules)
import daisysp_mit      # MIT modules only (55 modules + 18 utilities)
```

## Common Patterns

### Basic Module Usage
```nim
var module: ModuleName
module.init(48000.0)  # Initialize with sample rate
module.setParameter(value)  # Set parameters
let output = module.process(input)  # Process audio
```

### Constants
```nim
const SR = 48000.0  # Sample rate
const BUFFER_SIZE = 256
```

---

## Control Modules

### Line (LGPL)
Generates linear segments for envelopes.
```nim
var line: Line
line.init(SR)
line.start(0.0, 1.0, 1.0)  # start, end, duration
var finished: uint8 = 0
let value = line.process(addr finished)
```

### AdEnv (MIT)
Attack-Decay envelope generator.
```nim
var env: AdEnv
env.init(SR)
env.setTime(0.01, 0.5)  # attack, decay (seconds)
env.setMin(0.0)
env.setMax(1.0)
env.setCurve(0.0)  # -100 to 100
env.trigger()
let value = env.process()
if env.isRunning(): # ...
```

### Adsr (MIT)
Attack-Decay-Sustain-Release envelope.
```nim
var adsr: Adsr
adsr.init(SR)
adsr.setAttackTime(0.01, 0.0)  # time, shape
adsr.setDecayTime(0.1)
adsr.setSustainLevel(0.7)
adsr.setReleaseTime(0.2)
let value = adsr.process(gate)  # gate: bool
# Segments: ADSR_SEG_IDLE, ADSR_SEG_ATTACK, ADSR_SEG_DECAY, ADSR_SEG_RELEASE
```

### Phasor (MIT)
Ramp wave oscillator (0 to 1).
```nim
var phasor: Phasor
phasor.init(SR)
phasor.setFreq(1.0)
let phase = phasor.process()  # 0.0 to 1.0
```

---

## Drum Synthesizers (MIT)

### AnalogBassDrum
```nim
var kick: AnalogBassDrum
kick.init(SR)
kick.setFreq(60.0)         # 20-200 Hz
kick.setTone(0.5)          # 0-1
kick.setDecay(0.5)         # 0-1
kick.setAttackFmAmount(0.5)
kick.setSelfFmAmount(0.5)
let sample = kick.process(trigger)  # trigger: bool
```

### AnalogSnareDrum
```nim
var snare: AnalogSnareDrum
snare.init(SR)
snare.setFreq(200.0)    # 50-500 Hz
snare.setTone(0.5)      # 0-1
snare.setDecay(0.3)     # 0-1
snare.setSnappy(0.7)    # 0-1
let sample = snare.process(trigger)
```

### HiHat
```nim
var hihat: HiHat
hihat.init(SR)
hihat.setFreq(3000.0)    # 1000-8000 Hz
hihat.setTone(0.5)       # 0-1
hihat.setDecay(0.2)      # 0-1
hihat.setNoisiness(0.8)  # 0-1
let sample = hihat.process(trigger)
```

### SynthBassDrum
```nim
var kick: SynthBassDrum
kick.init(SR)
kick.setFreq(50.0)    # 20-200 Hz
kick.setDirt(0.3)     # 0-1 (distortion)
kick.setDecay(0.5)    # 0-1
let sample = kick.process(trigger)
```

### SyntheticSnareDrum
```nim
var snare: SyntheticSnareDrum
snare.init(SR)
snare.setFreq(200.0)   # 50-500 Hz
snare.setFmAmount(0.5) # 0-1
snare.setDecay(0.3)    # 0-1
snare.setSnappy(0.7)   # 0-1
let sample = snare.process(trigger)
```

---

## Dynamics

### Balance (LGPL)
Amplitude follower and balance control.
```nim
var balance: Balance
balance.init(SR)
balance.setHp(10.0)      # HP filter freq
balance.setSmooth(0.5)   # Smoothing
let out = balance.process(sig, comp)  # sig to process, comp to compare
```

### Compressor (LGPL)
Dynamic range compressor.
```nim
var comp: Compressor
comp.init(SR)
comp.setThreshold(-20.0)  # dB
comp.setRatio(4.0)        # 1:N
comp.setAttack(0.01)      # seconds
comp.setRelease(0.1)      # seconds
comp.setMakeup(6.0)       # dB
let out = comp.process(input)
```

### CrossFade (MIT)
Crossfade between two signals.
```nim
var xfade: CrossFade
xfade.init(CROSSFADE_LIN)  # LIN, CPOW, LOG, EXP
xfade.setPos(0.5)  # 0=in1, 1=in2
var a: cfloat = input1
var b: cfloat = input2
let out = xfade.process(a, b)
```

### Limiter (MIT)
Peak limiter (brick wall).
```nim
var limiter: Limiter
limiter.init()
var buffer: array[256, cfloat]
# Fill buffer...
limiter.processBlock(addr buffer[0], 256, 1.0)  # data, size, preGain
```

---

## Effects

### Bitcrush (LGPL)
Bit depth and sample rate reduction.
```nim
var crush: Bitcrush
crush.init(SR)
crush.setBitDepth(8.0)     # 1-16
crush.setCrushRate(0.5)    # 0-1
let out = crush.process(input)
```

### Fold (LGPL)
Wave folder.
```nim
var fold: Fold
fold.init()
fold.setIncrement(1.0)  # Folding amount
let out = fold.process(input)
```

### ReverbSc (LGPL)
Stereo reverb (Sean Costello algorithm).
```nim
var reverb: ReverbSc
reverb.init(SR)
reverb.setFeedback(0.85)  # 0-1 (don't exceed 0.99)
reverb.setLpFreq(8000.0)  # Low-pass filter
var outL, outR: cfloat
reverb.process(inL, inR, addr outL, addr outR)
```

### Autowah (MIT)
Auto-wah effect.
```nim
var wah: Autowah
wah.init(SR)
wah.setLevel(0.5)    # 0-1
wah.setWah(0.5)      # 0-1
wah.setDryWet(0.5)   # 0-1
let out = wah.process(input)
```

### Chorus (MIT)
Chorus effect.
```nim
var chorus: Chorus
chorus.init(SR)
chorus.setLfoDepth(0.5)    # 0-1
chorus.setLfoFreq(0.5)     # Hz
chorus.setDelay(0.5)       # 0-1
chorus.setFeedback(0.3)    # 0-1
let out = chorus.process(input)
```

### Decimator (MIT)
Sample rate and bit depth reduction.
```nim
var dec: Decimator
dec.init()
dec.setDownsampleFactor(4.0)  # Downsample amount
dec.setBitcrushFactor(0.5)    # Bit reduction 0-1
# or: dec.setBitsToPreserve(8.0)
let out = dec.process(input)
```

### Flanger (MIT)
Flanger effect.
```nim
var flanger: Flanger
flanger.init(SR)
flanger.setFeedback(0.7)   # 0-1
flanger.setLfoDepth(0.5)   # 0-1
flanger.setLfoFreq(0.3)    # Hz
flanger.setDelay(0.5)      # 0-1
let out = flanger.process(input)
```

### Overdrive (MIT)
Overdrive/distortion.
```nim
var od: Overdrive
od.init()
od.setDrive(0.7)  # 0-1
let out = od.process(input)
```

### PitchShifter (MIT)
Pitch shifting effect.
```nim
var shifter: PitchShifter
shifter.init(SR)
shifter.setTransposition(12.0)  # Semitones
shifter.setDelSize(4096)        # Buffer size
shifter.setFun(0.5)             # "Fun" parameter 0-1
let out = shifter.process(input)
```

### Phaser (MIT)
Phaser effect.
```nim
var phaser: Phaser
phaser.init(SR)
phaser.setLfoDepth(0.5)   # 0-1
phaser.setLfoFreq(0.3)    # Hz
phaser.setFeedback(0.7)   # 0-1
phaser.setPoles(4)        # Number of poles
let out = phaser.process(input)
```

### SampleRateReducer (MIT)
Sample rate reduction.
```nim
var reducer: SampleRateReducer
reducer.init()
reducer.setFreq(8000.0)  # Target sample rate
let out = reducer.process(input)
```

### Tremolo (MIT)
Amplitude modulation.
```nim
var trem: Tremolo
trem.init(SR)
trem.setFreq(5.0)        # LFO frequency
trem.setWaveform(0)      # Waveform type
trem.setDepth(0.5)       # 0-1
let out = trem.process(input)
```

### Wavefolder (MIT)
Wave folding distortion.
```nim
var folder: Wavefolder
folder.init()
folder.setGain(2.0)  # Fold amount
let out = folder.process(input)
```

---

## Filters

### AllPass (LGPL)
Allpass filter (for reverbs/delays).
```nim
var allpass: AllPass
var buffer: array[1000, cfloat]
allpass.init(SR, addr buffer[0], 1000)
allpass.setFreq(1000.0)  # Delay time in ms
let out = allpass.process(input)
```

### Atone (LGPL)
First-order high-pass filter.
```nim
var atone: Atone
atone.init(SR)
atone.setFreq(1000.0)  # Cutoff Hz
let out = atone.process(input)
```

### Biquad (LGPL)
Biquad filter.
```nim
var biquad: Biquad
biquad.init(SR)
biquad.setFc(1000.0)  # Center frequency
biquad.setQ(0.707)    # Q factor
biquad.setRes(0.5)    # Resonance (alternative to Q)
let out = biquad.process(input)
```

### Comb (LGPL)
Comb filter.
```nim
var comb: Comb
var buffer: array[2000, cfloat]
comb.init(SR, addr buffer[0], 2000)
comb.setFreq(100.0)     # Frequency in ms
comb.setRevTime(3.0)    # Reverb time in seconds
let out = comb.process(input)
```

### Mode (LGPL)
Modal filter.
```nim
var mode: Mode
mode.init(SR)
mode.setFreq(440.0)  # Center frequency
mode.setQ(50.0)      # Quality factor
mode.clear()         # Clear filter state
let out = mode.process(input)
```

### MoogLadder (LGPL)
Moog ladder filter (4-pole low-pass).
```nim
var moog: MoogLadder
moog.init(SR)
moog.setFreq(1000.0)  # Cutoff Hz
moog.setRes(0.7)      # Resonance 0-1
let out = moog.process(input)
```

### NlFilt (LGPL)
Nonlinear filter.
```nim
var nlfilt: NlFilt
nlfilt.init()
nlfilt.setA(0.5)  # Coefficients
nlfilt.setB(0.5)
nlfilt.setC(0.5)
nlfilt.setD(0.5)
let out = nlfilt.process(input)
```

### Tone (LGPL)
First-order low-pass filter.
```nim
var tone: Tone
tone.init(SR)
tone.setFreq(1000.0)  # Cutoff Hz
let out = tone.process(input)
let freq = tone.getFreq()
```

### Fir (MIT)
FIR filter with custom impulse response.
```nim
var fir: Fir
var ir: array[128, cfloat]
# Fill IR buffer...
fir.init(addr ir[0], 128)
fir.setIR(addr ir[0], 128)  # Update IR
let out = fir.process(input)
```

### LadderFilter (MIT)
Ladder filter with multiple modes.
```nim
var ladder: LadderFilter
ladder.init(SR)
ladder.setFreq(1000.0)  # Cutoff Hz
ladder.setRes(0.7)      # Resonance 0-1.8
let out = ladder.process(input)
```

### OnePole (MIT)
One-pole filter.
```nim
var onepole: OnePole
onepole.init()
onepole.setFrequency(1000.0)
let out = onepole.process(input)
let freq = onepole.getFrequency()
```

### Svf (MIT)
State variable filter (multi-mode).
```nim
var svf: Svf
svf.init(SR)
svf.setFreq(1000.0)  # Cutoff Hz
svf.setRes(0.7)      # Resonance 0-1
svf.setDrive(0.5)    # Drive 0-1
svf.process(input)
let low = svf.low()
let band = svf.band()
let high = svf.high()
let notch = svf.notch()
let peak = svf.peak()
# Modes: SVF_LOW, SVF_BAND, SVF_HIGH, SVF_NOTCH, SVF_PEAK
```

### Soap (MIT)
Soap filter (resonant low-pass).
```nim
var soap: Soap
soap.init(SR)
soap.setFrequency(1000.0)
let out = soap.process(input)
```

---

## Noise Generators (MIT)

### ClockedNoise
```nim
var noise: ClockedNoise
noise.init(SR)
noise.setFreq(1000.0)  # Update rate
noise.sync()           # Sync to phase
let sample = noise.process()  # No argument!
```

### Dust
Random impulses (like dust particles).
```nim
var dust: Dust
dust.init()
dust.setDensity(100.0)  # Impulses per second
let sample = dust.process()
let d = dust.getDensity()
```

### FractalNoise
Fractal/1/f noise generator.
```nim
var fractal: FractalNoise
fractal.init(SR)
fractal.setFreq(1000.0)  # Update frequency
fractal.setColor(0.5)    # 0=white, 1=brown
let sample = fractal.process()
```

### Grainlet
Granular noise synthesis.
```nim
var grain: Grainlet
grain.init(SR)
grain.setFreq(100.0)         # Grain frequency
grain.setFormantFreq(500.0)  # Formant frequency
grain.setShape(0.5)          # 0-1
grain.setBleed(0.3)          # 0-1
let sample = grain.process()
```

### Particle
Particle noise.
```nim
var particle: Particle
particle.init(SR)
particle.setFreq(100.0)    # Particle rate
particle.setSpread(0.5)    # 0-1
particle.setDensity(0.5)   # 0-1
particle.setGain(0.8)      # 0-1
let sample = particle.process()
```

### WhiteNoise
White noise generator.
```nim
var white: WhiteNoise
white.init()
white.setAmp(0.5)
let sample = white.process()
let amp = white.getAmp()
```

---

## Physical Modeling

### Pluck (LGPL)
Karplus-Strong plucked string.
```nim
var pluck: Pluck
var buffer: array[1024, cfloat]
pluck.init(SR, addr buffer[0], 1024, PLUCK_MODE_RECURSIVE)
# Modes: PLUCK_MODE_RECURSIVE, PLUCK_MODE_WEIGHTED_AVERAGE
var trig: cfloat = 1.0
pluck.setFreq(220.0)
pluck.setDamp(0.5)   # 0-1
pluck.setDecay(0.9)  # 0-1
pluck.setAmp(0.8)
let sample = pluck.process(trig)
```

### PolyPluck (LGPL)
Polyphonic plucked string.
```nim
var poly: PolyPluck
poly.init(SR)
poly.setFreq(220.0)
poly.setDecay(0.5)  # 0-1
let sample = poly.process(trig)  # trig: cfloat
```

### Drip (MIT)
Water drip physical model.
```nim
var drip: Drip
drip.init(SR, 0.5)  # sample_rate, dettack
let sample = drip.process(trigger)  # trigger: bool
```

### KarplusString (MIT)
Enhanced Karplus-Strong string.
```nim
var string: KarplusString
string.init(SR)
string.setFreq(220.0)
string.setDamping(0.5)       # 0-1
string.setNonLinearity(0.3)  # 0-1
string.setBrightness(0.7)    # 0-1
string.reset()
let sample = string.process(input)  # Excitation signal
```

### ModalVoice (MIT)
Modal synthesis voice.
```nim
var modal: ModalVoice
modal.init(SR)
modal.setFreq(220.0)
modal.setAccent(0.8)        # 0-1
modal.setStructure(0.5)     # 0-1
modal.setBrightness(0.5)    # 0-1
modal.setDamping(0.5)       # 0-1
modal.setSustain(false)
modal.setAuxGainMix(0.5)
modal.trig()
let main = modal.process()
let aux = modal.auxProcess()
```

### Resonator (MIT)
Resonant body physical model.
```nim
var reso: Resonator
reso.init(0.5, 24, SR)  # position, resolution, sample_rate
reso.setFreq(220.0)
reso.setStructure(0.5)    # 0-1
reso.setBrightness(0.5)   # 0-1
reso.setDamping(0.5)      # 0-1
let sample = reso.process(input)
```

### StringVoice (MIT)
Complete string voice.
```nim
var string: StringVoice
string.init(SR)
string.setFreq(220.0)
string.setAccent(0.8)       # 0-1
string.setStructure(0.5)    # 0-1
string.setBrightness(0.5)   # 0-1
string.setDamping(0.5)      # 0-1
let sample = string.process(trigger)  # trigger: bool
```

---

## Sampling

### GranularPlayer (MIT)
Granular sample player.
```nim
var player: GranularPlayer
player.init(SR)
var sample: array[10000, cfloat]
# Load sample data...
player.setSample(addr sample[0], 10000)
player.setFreq(1.0)              # Playback speed
player.setGrainSize(0.1)         # 0-1
player.setGrainDensity(0.5)      # 0-1
player.setPlaybackPosition(0.5)  # 0-1
let out = player.process()
```

---

## Synthesis

### BlOsc (LGPL)
Band-limited oscillator.
```nim
var osc: BlOsc
osc.init(SR)
osc.setFreq(440.0)
osc.setAmp(0.8)
osc.setWaveform(0)  # Waveform type
let sample = osc.process()
```

### Fm2 (MIT)
2-operator FM synthesizer.
```nim
var fm: Fm2
fm.init(SR)
fm.setFrequency(440.0)
fm.setRatio(2.0)      # Modulator ratio
fm.setIndex(5.0)      # Modulation index
fm.reset()
let sample = fm.process()
```

### FormantOsc (MIT)
Formant oscillator.
```nim
var formant: FormantOsc
formant.init(SR)
formant.setFormantFreq(500.0)
formant.setCarrierFreq(100.0)
formant.setPhaseShift(0.0)  # 0-1
let sample = formant.process()
```

### HarmonicOsc (MIT)
Harmonic oscillator (additive synthesis).
```nim
var harm: HarmonicOsc
harm.init(SR)
harm.setFreq(440.0)
harm.setAmp(0.8)
harm.setFirstHarmIdx(1.0)  # First harmonic
let sample = harm.process()
```

### Oscillator (MIT)
Multi-waveform oscillator with polyBLEP.
```nim
var osc: Oscillator
osc.init(SR)
osc.setFreq(440.0)
osc.setAmp(0.8)
osc.setWaveform(WAVE_POLYBLEP_SAW)
# Waveforms: WAVE_SIN, WAVE_TRI, WAVE_SAW, WAVE_RAMP, WAVE_SQUARE
#            WAVE_POLYBLEP_TRI, WAVE_POLYBLEP_SAW, WAVE_POLYBLEP_SQUARE
osc.setPw(0.5)      # Pulse width (for square)
osc.reset(0.0)      # Reset phase
let sample = osc.process()
if osc.isEOR(): # End of rise
if osc.isEOC(): # End of cycle
if osc.isRising():
if osc.isFalling():
```

### OscillatorBank (MIT)
Bank of sine oscillators.
```nim
var bank: OscillatorBank
bank.init(SR)
bank.setFreq(100.0)  # Fundamental
var amplitudes: array[7, cfloat] = [1.0, 0.5, 0.3, 0.2, 0.1, 0.05, 0.02]
bank.setAmplitudes(addr amplitudes[0])
bank.setSingleAmp(0.5, 0)  # amp, index
bank.setGain(0.8)
let sample = bank.process()
```

### VariableSawOsc (MIT)
Variable saw/square oscillator.
```nim
var vsaw: VariableSawOsc
vsaw.init(SR)
vsaw.setFreq(440.0)
vsaw.setPW(0.5)          # Pulse width 0-1
vsaw.setWaveshape(0.5)   # Saw to square morph
let sample = vsaw.process()
```

### VariableShapeOsc (MIT)
Variable shape oscillator with sync.
```nim
var vshape: VariableShapeOsc
vshape.init(SR)
vshape.setFreq(440.0)
vshape.setPW(0.5)
vshape.setWaveshape(0.5)  # Shape morph
vshape.setSync(true)
vshape.setSyncFreq(880.0)
let sample = vshape.process()
```

### Vosim (MIT)
VOSIM synthesis (voice simulator).
```nim
var vosim: Vosim
vosim.init(SR)
vosim.setFreq(100.0)
vosim.setForm1Freq(500.0)
vosim.setForm2Freq(1500.0)
let sample = vosim.process()
```

### ZOscillator (MIT)
Z-plane oscillator.
```nim
var zosc: ZOscillator
zosc.init(SR)
zosc.setFreq(440.0)
zosc.setFormantFreq(1000.0)
zosc.setShape(0.5)  # 0-1
zosc.setMode(0.5)   # 0-1
let sample = zosc.process()
```

---

## Utility Modules

### Jitter (LGPL)
Random jitter/brownian noise.
```nim
var jitter: Jitter
jitter.init(SR)
jitter.setAmp(1.0)
jitter.setCpsMin(0.5)  # Min rate
jitter.setCpsMax(2.0)  # Max rate
let sample = jitter.process()
```

### Port (LGPL)
Portamento/slew limiter.
```nim
var port: Port
port.init(SR, 0.05)  # sample_rate, half-time
port.setHtime(0.1)   # Half-time in seconds
let smooth = port.process(input)
let htime = port.getHtime()
```

### DcBlock (MIT)
DC blocking filter.
```nim
var dcblock: DcBlock
dcblock.init(SR)
let out = dcblock.process(input)
```

### DelayLineFloat (MIT)
Delay line (max 48000 samples = 1 second @ 48kHz).
```nim
var delay: DelayLineFloat
delay.init()
delay.setDelay(1000)  # Samples (csize_t)
delay.setDelayFloat(1000.5)  # Samples (cfloat, interpolated)
delay.write(input)
let out = delay.read()
let outDelayed = delay.readWithDelay(500.0)  # Custom delay
let outHermite = delay.readHermite(500.5)    # Hermite interpolation
delay.reset()
```

### Looper (MIT)
Audio looper with modes.
```nim
var looper: Looper
var buffer: array[48000, cfloat]
looper.init(addr buffer[0], 48000)
looper.setMode(LooperMode.NORMAL)
# Modes: NORMAL, ONETIME_DUB, REPLACE, FRIPPERTRONICS
looper.setHalfSpeed(false)
looper.setReverse(false)
looper.setPosition(0.5)      # 0-1
looper.incrementPosition(0.01)
looper.trigRecord()
looper.clear()
let out = looper.process(input)
if looper.recording():
let pos = looper.getPosition()
let len = looper.getLength()
let size = looper.getCurrentSize()
```

### Metro (MIT)
Metronome/clock generator.
```nim
var metro: Metro
metro.init(1.0, SR)  # freq, sample_rate
metro.setFreq(2.0)   # Hz
metro.reset()
let tick = metro.process()  # Returns 1 on tick, 0 otherwise
```

### MayTrig (MIT)
Probabilistic trigger.
```nim
var maytrig: MayTrig
maytrig.init(SR)
maytrig.setProbability(0.5)  # 0-1
let trig = maytrig.process()  # Random trigger
```

### SampleHold (MIT)
Sample and hold.
```nim
var sh: SampleHold
# No init() method!
let out = sh.process(trigger, input)  # trigger: bool, input: cfloat
```

### SmoothRandom (MIT)
Smoothly interpolated random values.
```nim
var smooth: SmoothRandom
smooth.init(SR)
smooth.setFreq(1.0)  # Update rate Hz
let value = smooth.process()
```

---

## DSP Utility Functions (MIT)

All in `daisysp_mit` module:

### Math Functions
```nim
let clamped = fclamp(input, min, max)    # Clamp value
let power = fastpower(2.0, 3)            # Fast power (approximate)
let root = fastroot(8.0, 3)              # Fast root (approximate)
let mod = fastmod1f(x)                   # Fast modulo 1.0
let p10 = pow10f(2.0)                    # 10^x
let log2 = fastlog2f(8.0)                # Fast log2
let log10 = fastlog10f(100.0)            # Fast log10
```

### Musical Functions
```nim
let freq = mtof(69.0)  # MIDI note to frequency (A4 = 440Hz)
```

### Signal Processing
```nim
var output: cfloat = 0.0
fonepole(output, input, 0.5)  # One-pole filter (in-place)

let limited = softLimit(x)     # Soft limiter
let clipped = softClip(x)      # Soft clipper
let saturated = softSaturate(input, 0.5)  # Soft saturation
```

### PolyBLEP Functions
```nim
let blep1 = thisBlepSample(t)           # Current PolyBLEP
let blep2 = nextBlepSample(t)           # Next PolyBLEP
let int1 = thisIntegratedBlepSample(t)  # Integrated current
let int2 = nextIntegratedBlepSample(t)  # Integrated next
```

### Utilities
```nim
let power2 = getNextPower2(100)  # Returns 128
```

---

## Common Parameter Ranges

| Parameter | Typical Range | Notes |
|-----------|---------------|-------|
| Sample Rate | 44100-96000 | Hz |
| Frequency | 20-20000 | Hz |
| Q Factor | 0.5-100 | Higher = narrower |
| Resonance | 0.0-1.0 | Sometimes 0-2 |
| Envelope Times | 0.001-10.0 | Seconds |
| LFO Rate | 0.01-100 | Hz |
| Amplitude | 0.0-1.0 | Normalized |
| Position/Mix | 0.0-1.0 | 0=left/A, 1=right/B |
| MIDI Note | 0-127 | 69 = A4 = 440Hz |

---

## Tips

- Always initialize modules with `init()` before use
- Use `const SR = 48000.0` for sample rate
- Remember to trigger envelopes and drums
- Some modules need external buffers (AllPass, Comb, DelayLine, Looper)
- Template classes need `<>` in importcpp (HiHat, DelayLine)
- Check if modules need var parameters (CrossFade)
- Use DSP utilities for common operations (clamp, mtof, etc.)

---

**Version:** 1.0.0  
**Modules:** 73  
**Utilities:** 18  
**Total:** 91 wrapped items
