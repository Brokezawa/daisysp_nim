## Advanced example showing audio buffer processing with DaisySP
## This demonstrates how to process audio buffers using various DSP modules

import daisysp
import std/random
import std/math

const
  SAMPLE_RATE = 48000.0
  BUFFER_SIZE = 512
  DURATION_SAMPLES = SAMPLE_RATE.int * 2  # 2 seconds

proc generateWhiteNoise(size: int): seq[cfloat] =
  result = newSeq[cfloat](size)
  for i in 0..<size:
    result[i] = (float(rand(1000)) / 500.0 - 1.0).cfloat

proc generateSineWave(freq: float, sampleRate: float, size: int): seq[cfloat] =
  result = newSeq[cfloat](size)
  for i in 0..<size:
    let phase = 2.0 * PI * freq * float(i) / sampleRate
    result[i] = sin(phase).cfloat

proc demonstrateLowPassFilter() =
  echo "\n=== Low-Pass Filter Demo ==="
  echo "Filtering white noise through a Tone filter"
  
  var tone: Tone
  tone.init(SAMPLE_RATE.cfloat)
  tone.setFreq(1000.0)  # 1kHz cutoff
  
  let noise = generateWhiteNoise(BUFFER_SIZE)
  var filtered = newSeq[cfloat](BUFFER_SIZE)
  
  for i in 0..<BUFFER_SIZE:
    filtered[i] = tone.process(noise[i])
  
  echo "  Processed ", BUFFER_SIZE, " samples"
  echo "  First 5 input:  ", noise[0..4]
  echo "  First 5 output: ", filtered[0..4]

proc demonstrateMoogFilter() =
  echo "\n=== Moog Ladder Filter Demo ==="
  echo "Processing a sine wave through resonant filter"
  
  var moog: MoogLadder
  moog.init(SAMPLE_RATE.cfloat)
  moog.setFreq(440.0)   # Resonant frequency
  moog.setRes(0.8)      # High resonance
  
  let input = generateSineWave(220.0, SAMPLE_RATE, BUFFER_SIZE)
  var output = newSeq[cfloat](BUFFER_SIZE)
  
  for i in 0..<BUFFER_SIZE:
    output[i] = moog.process(input[i])
  
  echo "  Processed ", BUFFER_SIZE, " samples"
  echo "  Peak output value: ", output.max

proc demonstrateCompressor() =
  echo "\n=== Compressor Demo ==="
  echo "Applying dynamic range compression"
  
  var comp: Compressor
  comp.init(SAMPLE_RATE.cfloat)
  comp.setThreshold(-20.0)  # -20dB threshold
  comp.setRatio(4.0)        # 4:1 compression ratio
  comp.setAttack(0.005)     # 5ms attack
  comp.setRelease(0.1)      # 100ms release
  comp.setMakeup(6.0)       # 6dB makeup gain
  
  let input = generateSineWave(100.0, SAMPLE_RATE, BUFFER_SIZE)
  var output = newSeq[cfloat](BUFFER_SIZE)
  
  for i in 0..<BUFFER_SIZE:
    output[i] = comp.process(input[i] * 2.0)  # Amplified input
  
  echo "  Input range: ", input.min, " to ", input.max
  echo "  Output range: ", output.min, " to ", output.max

proc demonstrateStereoReverb() =
  echo "\n=== Stereo Reverb Demo ==="
  echo "Adding reverb to a dry signal"
  
  var reverb: ReverbSc
  discard reverb.init(SAMPLE_RATE.cfloat)
  reverb.setFeedback(0.85)   # Long decay
  reverb.setLpFreq(10000.0)  # Bright reverb
  
  let drySignal = generateSineWave(440.0, SAMPLE_RATE, BUFFER_SIZE)
  var wetL = newSeq[cfloat](BUFFER_SIZE)
  var wetR = newSeq[cfloat](BUFFER_SIZE)
  
  for i in 0..<BUFFER_SIZE:
    var outL, outR: cfloat
    discard reverb.process(drySignal[i], drySignal[i], addr outL, addr outR)
    wetL[i] = outL
    wetR[i] = outR
  
  echo "  Processed ", BUFFER_SIZE, " samples"
  echo "  Left channel first 5: ", wetL[0..4]
  echo "  Right channel first 5: ", wetR[0..4]

proc demonstrateBitcrush() =
  echo "\n=== Bitcrush Effect Demo ==="
  echo "Lo-fi effect with bit depth reduction"
  
  var bitcrush: Bitcrush
  bitcrush.init(SAMPLE_RATE.cfloat)
  bitcrush.setBitDepth(4.0)      # 4-bit (lo-fi)
  bitcrush.setCrushRate(0.3)     # Sample rate reduction
  
  let input = generateSineWave(440.0, SAMPLE_RATE, BUFFER_SIZE)
  var output = newSeq[cfloat](BUFFER_SIZE)
  
  for i in 0..<BUFFER_SIZE:
    output[i] = bitcrush.process(input[i])
  
  echo "  Original samples: ", input[0..4]
  echo "  Crushed samples:  ", output[0..4]

proc demonstrateEnvelope() =
  echo "\n=== Envelope Generator Demo ==="
  echo "Generating an attack-release envelope"
  
  var line: Line
  line.init(SAMPLE_RATE.cfloat)
  
  var envelope = newSeq[cfloat](BUFFER_SIZE)
  var finished: uint8 = 0
  
  # Attack phase
  line.start(0.0, 1.0, 0.1)  # 100ms attack
  
  for i in 0..<BUFFER_SIZE:
    envelope[i] = line.process(addr finished)
    if finished == 1 and i < BUFFER_SIZE div 2:
      # Start release phase halfway through
      line.start(1.0, 0.0, 0.2)  # 200ms release
      finished = 0
  
  echo "  Generated ", BUFFER_SIZE, " envelope samples"
  echo "  First 10: ", envelope[0..9]

proc demonstrateOscillator() =
  echo "\n=== Band-Limited Oscillator Demo ==="
  echo "Generating different waveforms"
  
  var osc: BlOsc
  osc.init(SAMPLE_RATE.cfloat)
  osc.setFreq(220.0)    # A3
  osc.setAmp(0.5)
  
  echo "  Generating waveforms at 220 Hz:"
  
  for waveform in 0..2:
    osc.setWaveform(waveform.cint)
    var samples = newSeq[cfloat](10)
    for i in 0..<10:
      samples[i] = osc.process()
    echo "    Waveform ", waveform, ": ", samples[0..4]

proc main() =
  randomize()
  
  echo "DaisySP Advanced Examples"
  echo "========================="
  echo "Sample Rate: ", SAMPLE_RATE, " Hz"
  echo "Buffer Size: ", BUFFER_SIZE, " samples"
  
  demonstrateLowPassFilter()
  demonstrateMoogFilter()
  demonstrateCompressor()
  demonstrateStereoReverb()
  demonstrateBitcrush()
  demonstrateEnvelope()
  demonstrateOscillator()
  
  echo "\n✓ All demonstrations completed successfully!"

when isMainModule:
  main()
