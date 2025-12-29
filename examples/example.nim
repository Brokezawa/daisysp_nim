## Example demonstrating the DaisySP Nim wrapper
## This example shows how to use various DaisySP modules

import ../daisysp
import std/random

proc main() =
  echo "DaisySP Nim Wrapper Examples"
  echo "============================\n"
  
  let sampleRate: cfloat = 48000.0
  
  # Example 1: Tone Filter (Low-pass filter)
  echo "1. Tone Filter Example:"
  var tone: Tone
  tone.init(sampleRate)
  tone.setFreq(1000.0)  # Set cutoff to 1kHz
  
  let inputSignal: cfloat = 0.5
  let filteredSignal = tone.process(inputSignal)
  echo "   Input: ", inputSignal, " -> Filtered: ", filteredSignal
  echo "   Filter frequency: ", tone.getFreq(), " Hz\n"
  
  # Example 2: Compressor
  echo "2. Compressor Example:"
  var comp: Compressor
  comp.init(sampleRate)
  comp.setThreshold(-20.0)  # -20dB threshold
  comp.setRatio(4.0)        # 4:1 ratio
  comp.setAttack(0.001)     # 1ms attack
  comp.setRelease(0.1)      # 100ms release
  
  let compInput: cfloat = 0.8
  let compOutput = comp.process(compInput)
  echo "   Input: ", compInput, " -> Compressed: ", compOutput, "\n"
  
  # Example 3: Reverb
  echo "3. Reverb Example:"
  var reverb: ReverbSc
  discard reverb.init(sampleRate)
  reverb.setFeedback(0.85)   # Long reverb tail
  reverb.setLpFreq(8000.0)   # Damping at 8kHz
  
  let in1: cfloat = 0.5
  let in2: cfloat = 0.5
  var out1: cfloat
  var out2: cfloat
  discard reverb.process(in1, in2, addr out1, addr out2)
  echo "   Input L/R: ", in1, "/", in2
  echo "   Output L/R: ", out1, "/", out2, "\n"
  
  # Example 4: Moog Ladder Filter
  echo "4. Moog Ladder Filter Example:"
  var moog: MoogLadder
  moog.init(sampleRate)
  moog.setFreq(440.0)  # A4 note
  moog.setRes(0.7)     # Resonance
  
  let moogInput: cfloat = 0.6
  let moogOutput = moog.process(moogInput)
  echo "   Input: ", moogInput, " -> Filtered: ", moogOutput, "\n"
  
  # Example 5: Pluck (Physical modeling)
  echo "5. Pluck Physical Model Example:"
  var pluck: Pluck
  var pluckBuffer = newSeq[cfloat](256)
  for i in 0..<pluckBuffer.len:
    pluckBuffer[i] = (float(rand(1000)) / 1000.0 - 0.5).cfloat * 2.0
  
  pluck.init(sampleRate, addr pluckBuffer[0], 256, PLUCK_MODE_RECURSIVE)
  pluck.setFreq(220.0)  # A3 note
  pluck.setDecay(0.9)   # Decay time
  pluck.setDamp(0.5)    # Damping
  pluck.setAmp(0.8)     # Amplitude
  
  var trigger: cfloat = 1.0  # Trigger the pluck
  let pluckSound = pluck.process(trigger)
  echo "   Pluck output: ", pluckSound, "\n"
  
  # Example 6: Bitcrush Effect
  echo "6. Bitcrush Effect Example:"
  var bitcrush: Bitcrush
  bitcrush.init(sampleRate)
  bitcrush.setBitDepth(8.0)      # 8-bit
  bitcrush.setCrushRate(0.5)     # Sample rate reduction
  
  let crushInput: cfloat = 0.7
  let crushOutput = bitcrush.process(crushInput)
  echo "   Input: ", crushInput, " -> Crushed: ", crushOutput, "\n"
  
  # Example 7: Line (Envelope/Ramp generator)
  echo "7. Line Envelope Example:"
  var line: Line
  line.init(sampleRate)
  line.start(0.0, 1.0, 0.5)  # Ramp from 0 to 1.0 over 0.5 seconds
  
  # Process a few samples
  var finished: uint8 = 0
  for i in 0..<5:
    let value = line.process(addr finished)
    echo "   Sample ", i, ": ", value, " (finished: ", finished, ")"
  echo ""
  
  # Example 8: BlOsc (Band-limited Oscillator)
  echo "8. Band-Limited Oscillator Example:"
  var osc: BlOsc
  osc.init(sampleRate)
  osc.setFreq(440.0)    # A4 note
  osc.setAmp(0.5)       # 50% amplitude
  osc.setWaveform(0)    # Waveform type
  
  let oscOutput = osc.process()
  echo "   Oscillator output: ", oscOutput, "\n"
  
  echo "Examples completed successfully!"

when isMainModule:
  main()
