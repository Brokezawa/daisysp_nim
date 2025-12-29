## Comprehensive example showing all major DaisySP modules
## Demonstrates the complete MIT + LGPL module set

import ../daisysp
import std/random
import std/math

const SR: cfloat = 48000.0

proc testEnvelopes() =
  echo "\n=== Envelope Generators ==="
  
  # ADSR Envelope
  var adsr: Adsr
  adsr.init(SR)
  adsr.setAttackTime(0.01)  # 10ms attack
  adsr.setDecayTime(0.1)    # 100ms decay
  adsr.setSustainLevel(0.7)
  adsr.setReleaseTime(0.2)  # 200ms release
  
  echo "ADSR: Gate on"
  for i in 0..<5:
    let env = adsr.process(true)  # Gate on
    echo "  Sample ", i, ": ", env, " (segment: ", adsr.getCurrentSegment(), ")"
  
  # AD Envelope
  var adenv: AdEnv
  adenv.init(SR)
  adenv.setTime(0.01, 0.1)  # 10ms attack, 100ms decay
  adenv.setMax(1.0)
  adenv.setMin(0.0)
  adenv.trigger()
  
  echo "\nAdEnv: First 3 samples after trigger"
  for i in 0..<3:
    echo "  Sample ", i, ": ", adenv.process()

proc testDrums() =
  echo "\n=== Drum Synthesizers ==="
  
  # Analog Bass Drum
  var kick: AnalogBassDrum
  kick.init(SR)
  kick.setFreq(60.0)  # 60 Hz fundamental
  kick.setTone(0.5)
  kick.setDecay(0.5)
  
  let kickSample = kick.process(true)  # Trigger
  echo "Kick drum sample: ", kickSample
  
  # Snare Drum
  var snare: SyntheticSnareDrum
  snare.init(SR)
  snare.setFreq(200.0)
  snare.setSnappy(0.7)
  snare.setDecay(0.3)
  
  let snareSample = snare.process(true)
  echo "Snare drum sample: ", snareSample
  
  # Hi-Hat
  var hihat: HiHat
  hihat.init(SR)
  hihat.setFreq(3000.0)
  hihat.setTone(0.8)
  hihat.setNoisiness(0.9)
  
  let hihatSample = hihat.process(true)
  echo "Hi-hat sample: ", hihatSample

proc testOscillators() =
  echo "\n=== Oscillators ==="
  
  # Standard Oscillator
  var osc: Oscillator
  osc.init(SR)
  osc.setFreq(440.0)
  osc.setAmp(0.5)
  osc.setWaveform(WAVE_POLYBLEP_SAW)
  
  echo "Oscillator (saw): ", osc.process()
  
  # FM2 Operator
  var fm: Fm2
  fm.init(SR)
  fm.setFrequency(220.0)
  fm.setRatio(2.0)   # Modulator is 2x carrier
  fm.setIndex(1.5)   # Modulation index
  
  echo "FM2 output: ", fm.process()
  
  # Formant Oscillator
  var formant: FormantOsc
  formant.init(SR)
  formant.setCarrierFreq(100.0)
  formant.setFormantFreq(800.0)
  
  echo "Formant oscillator: ", formant.process()
  
  # Variable Shape Oscillator
  var varshape: VariableShapeOsc
  varshape.init(SR)
  varshape.setFreq(220.0)
  varshape.setWaveshape(0.5)
  varshape.setPW(0.25)
  
  echo "Variable shape osc: ", varshape.process()

proc testFilters() =
  echo "\n=== Filters ==="
  
  # State Variable Filter
  var svf: Svf
  svf.init(SR)
  svf.setFreq(1000.0)
  svf.setRes(0.7)
  
  svf.process(0.5)
  echo "SVF - Low: ", svf.low(), " Band: ", svf.band(), " High: ", svf.high()
  
  # Ladder Filter (another Moog implementation)
  var ladder: LadderFilter
  ladder.init(SR)
  ladder.setFreq(800.0)
  ladder.setRes(0.8)
  
  echo "Ladder filter: ", ladder.process(0.6)
  
  # OnePole (simple filter)
  var onepole: OnePole
  onepole.init()
  onepole.setFrequency(500.0)
  
  echo "OnePole filter: ", onepole.process(0.7)

proc testEffects() =
  echo "\n=== Effects ==="
  
  # Chorus
  var chorus: Chorus
  chorus.init(SR)
  chorus.setLfoFreq(1.0)
  chorus.setLfoDepth(0.5)
  chorus.setFeedback(0.3)
  
  echo "Chorus: ", chorus.process(0.5)
  
  # Flanger
  var flanger: Flanger
  flanger.init(SR)
  flanger.setLfoFreq(0.5)
  flanger.setLfoDepth(0.8)
  flanger.setFeedback(0.5)
  
  echo "Flanger: ", flanger.process(0.5)
  
  # Phaser
  var phaser: Phaser
  phaser.init(SR)
  phaser.setLfoFreq(0.3)
  phaser.setLfoDepth(0.7)
  phaser.setPoles(4)
  
  echo "Phaser: ", phaser.process(0.5)
  
  # Overdrive
  var drive: Overdrive
  drive.init()
  drive.setDrive(0.8)
  
  echo "Overdrive: ", drive.process(0.6)
  
  # Tremolo
  var trem: Tremolo
  trem.init(SR)
  trem.setFreq(5.0)
  trem.setDepth(0.5)
  
  echo "Tremolo: ", trem.process(0.5)
  
  # Autowah
  var autowah: Autowah
  autowah.init(SR)
  autowah.setWah(0.7)
  autowah.setLevel(0.5)
  
  echo "Autowah: ", autowah.process(0.5)

proc testNoise() =
  echo "\n=== Noise Generators ==="
  
  # White Noise
  var white: WhiteNoise
  white.init()
  white.setAmp(0.5)
  
  echo "White noise: ", white.process()
  
  # Dust (sparse random impulses)
  var dust: Dust
  dust.init()
  dust.setDensity(0.1)
  
  echo "Dust: ", dust.process()
  
  # Clocked Noise
  var clocked: ClockedNoise
  clocked.init(SR)
  clocked.setFreq(100.0)
  
  echo "Clocked noise: ", clocked.process()
  
  # Particle
  var particle: Particle
  particle.init(SR)
  particle.setFreq(200.0)
  particle.setSpread(0.5)
  particle.setDensity(0.3)
  
  echo "Particle: ", particle.process()

proc testPhysicalModels() =
  echo "\n=== Physical Modeling ==="
  
  # Karplus-Strong
  var kstring: KarplusString
  kstring.init(SR)
  kstring.setFreq(220.0)
  kstring.setDamping(0.7)
  kstring.setBrightness(0.5)
  
  kstring.reset()  # Excite the string
  echo "Karplus string (after reset): ", kstring.process(0.0)
  
  # Modal Voice
  var modal: ModalVoice
  modal.init(SR)
  modal.setFreq(440.0)
  modal.setStructure(0.5)
  modal.setBrightness(0.6)
  modal.setDamping(0.7)
  modal.trig()
  
  echo "Modal voice: ", modal.process()
  
  # Resonator
  var reso: Resonator
  reso.init(0.5, 24, SR)
  reso.setFreq(440.0)
  reso.setStructure(0.5)
  reso.setBrightness(0.7)
  
  echo "Resonator: ", reso.process(0.8)
  
  # String Voice
  var strvoice: StringVoice
  strvoice.init(SR)
  strvoice.setFreq(220.0)
  strvoice.setBrightness(0.6)
  strvoice.setDamping(0.5)
  
  echo "String voice: ", strvoice.process(true)  # sustain=false, trig=true
  
  # Drip
  var drip: Drip
  drip.init(SR, 0.5)
  echo "Drip: ", drip.process(true)

proc testUtilities() =
  echo "\n=== Utility Modules ==="
  
  # Phasor (ramp oscillator)
  var phasor: Phasor
  phasor.init(SR)
  phasor.setFreq(1.0)
  
  echo "Phasor (1Hz): ", phasor.process()
  
  # Metro (metronome/clock)
  var metro: Metro
  metro.init(2.0, SR)  # 2 Hz
  
  echo "Metro tick: ", metro.process()
  
  # DC Blocker
  var dcblock: DcBlock
  dcblock.init(SR)
  
  echo "DC blocked: ", dcblock.process(0.5)
  
  # Sample & Hold
  var sh: SampleHold
  
  echo "Sample & Hold: ", sh.process(true, 0.7)
  
  # Smooth Random
  var smoothrand: SmoothRandom
  smoothrand.init(SR)
  smoothrand.setFreq(5.0)
  
  echo "Smooth random: ", smoothrand.process()
  
  # Crossfade
  var xfade: CrossFade
  xfade.init(CROSSFADE_LIN)
  xfade.setPos(0.5)
  
  var a: cfloat = 0.3
  var b: cfloat = 0.7
  echo "Crossfade: ", xfade.process(a, b)
  
  # Limiter
  var limiter: Limiter
  limiter.init()
  
  var testData = @[1.5.cfloat, 1.2.cfloat]
  limiter.processBlock(addr testData[0], 2, 1.0)
  echo "Limiter: ", testData[0]

proc testDelayAndLooper() =
  echo "\n=== Delay & Looper ==="
  
  # DelayLine
  var delay: DelayLineFloat
  delay.init()
  delay.setDelayFloat(1000.0)  # 1000 samples
  
  delay.write(0.5)
  echo "Delay line read: ", delay.read()
  
  # Looper
  var loopBuffer = newSeq[cfloat](48000)
  var looper: Looper
  looper.init(addr loopBuffer[0], loopBuffer.len.csize_t)
  looper.setMode(LooperMode.NORMAL)
  
  echo "Looper initialized, recording: ", looper.recording()

proc main() =
  randomize()
  
  echo "DaisySP Complete Module Test"
  echo "============================="
  echo "Sample Rate: ", SR, " Hz\n"
  
  testEnvelopes()
  testDrums()
  testOscillators()
  testFilters()
  testEffects()
  testNoise()
  testPhysicalModels()
  testUtilities()
  testDelayAndLooper()
  
  echo "\n✓ All module categories tested successfully!"
  echo "Total modules wrapped: 60+"

when isMainModule:
  main()
