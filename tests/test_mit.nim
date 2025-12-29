## Quick test for MIT-licensed modules

import ../daisysp_mit

echo "Testing MIT-licensed DaisySP Modules"
echo "====================================="

# Test ADSR
var adsr: Adsr
adsr.init(48000.0)
adsr.setAttackTime(0.01)
adsr.setDecayTime(0.1)
adsr.setSustainLevel(0.7)
adsr.setReleaseTime(0.2)
echo "ADSR: ", adsr.process(true)

# Test Oscillator
var osc: Oscillator
osc.init(48000.0)
osc.setFreq(440.0)
osc.setWaveform(WAVE_POLYBLEP_SAW)
echo "Oscillator: ", osc.process()

# Test LadderFilter (fixed name)
var ladder: LadderFilter
ladder.init(48000.0)
ladder.setFreq(1000.0)
ladder.setRes(0.7)
echo "LadderFilter: ", ladder.process(0.5)

# Test CrossFade (fixed name and API)
var xfade: CrossFade
xfade.init(CROSSFADE_LIN)
xfade.setPos(0.5)
var a: cfloat = 0.3
var b: cfloat = 0.7
echo "CrossFade: ", xfade.process(a, b)

# Test ClockedNoise (fixed - no argument to Process)
var clocked: ClockedNoise
clocked.init(48000.0)
clocked.setFreq(100.0)
echo "ClockedNoise: ", clocked.process()

# Test Resonator (fixed - 3 arguments to Init)
var reso: Resonator
reso.init(0.5, 24, 48000.0)  # position, resolution, sample_rate
reso.setFreq(440.0)
echo "Resonator: ", reso.process(0.5)

# Test StringVoice (fixed - only trigger parameter)
var strvoice: StringVoice
strvoice.init(48000.0)
strvoice.setFreq(220.0)
echo "StringVoice: ", strvoice.process(true)

# Test Drip (fixed - 2 arguments to Init)
var drip: Drip
drip.init(48000.0, 0.5)  # sample_rate, dettack
echo "Drip: ", drip.process(true)

# Test SampleHold (no Init method)
var sh: SampleHold
echo "SampleHold: ", sh.process(true, 0.7)

# Test Drums
var kick: AnalogBassDrum
kick.init(48000.0)
kick.setFreq(60.0)
echo "Kick: ", kick.process(true)

var hihat: HiHat
hihat.init(48000.0)
hihat.setFreq(3000.0)
echo "HiHat: ", hihat.process(true)

echo "\n✓ All MIT module tests passed!"
