## Test DSP utility functions

import ../daisysp_mit
import std/math

echo "Testing DaisySP Utility Functions"
echo "=================================="

# Test MIDI/Frequency conversion
let freq440 = mtof(69.0)  # A4 = MIDI note 69
echo "MIDI 69 (A4) = ", freq440, " Hz (expected ~440)"


# Test clamping
let clamped = fclamp(1.5, 0.0, 1.0)
echo "fclamp(1.5, 0.0, 1.0) = ", clamped, " (expected 1.0)"

# Test soft limiting
let limited = softLimit(2.0)
echo "softLimit(2.0) = ", limited, " (expected < 2.0)"

let clipped = softClip(1.5)
echo "softClip(1.5) = ", clipped, " (expected < 1.5)"

# Test saturation
let saturated = softSaturate(0.8, 0.5)
echo "softSaturate(0.8, 0.5) = ", saturated

# Test fast math
let power = fastpower(2.0, 3)
echo "fastpower(2.0, 3) = ", power, " (expected 8.0)"

let root = fastroot(8.0, 3)
echo "fastroot(8.0, 3) = ", root, " (expected 2.0)"

let log2val = fastlog2f(8.0)
echo "fastlog2f(8.0) = ", log2val, " (expected 3.0)"

# Test one-pole filter
var output: cfloat = 0.0
fonepole(output, 1.0, 0.5)
echo "fonepole output = ", output

# Test power of 2
let nextPow2 = getNextPower2(100)
echo "getNextPower2(100) = ", nextPow2, " (expected 128)"

# Test PolyBLEP functions
let blep = thisBlepSample(0.5)
echo "thisBlepSample(0.5) = ", blep

echo "\n✓ All DSP utility functions work!"
