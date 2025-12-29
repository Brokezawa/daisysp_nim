# Getting Started with DaisySP Nim Wrapper

## 5-Minute Quick Start

### Step 1: Verify Prerequisites

Make sure you have:
```bash
nim --version    # Should be 1.6.0 or later
clang++ --version  # Or g++
```

### Step 2: Check DaisySP Source

Ensure the DaisySP library is present:
```bash
ls DaisySP/DaisySP-LGPL/Source/
# Should show: Control  Dynamics  Effects  Filters  PhysicalModeling  Synthesis  Utility
```

### Step 3: Your First Program

Create `my_filter.nim`:

```nim
import daisysp

# Create and use a low-pass filter
var filter: Tone
filter.init(48000.0)  # 48kHz sample rate
filter.setFreq(1000.0)  # 1kHz cutoff

# Process some audio
let input: cfloat = 0.8
let output = filter.process(input)

echo "Input: ", input, " -> Output: ", output
```

### Step 4: Compile and Run

```bash
nim cpp -r my_filter.nim
```

That's it! You're processing audio with DaisySP in Nim! 🎉

## Common First Projects

### Project 1: Simple Low-Pass Filter

```nim
import daisysp

proc main() =
  var lpf: Tone
  lpf.init(48000.0)
  lpf.setFreq(2000.0)
  
  # Simulate processing a buffer
  for i in 0..<100:
    let input = float(i) / 100.0
    let output = lpf.process(input.cfloat)
    if i mod 10 == 0:
      echo "Sample ", i, ": ", output

main()
```

### Project 2: Compressor

```nim
import daisysp

proc main() =
  var comp: Compressor
  comp.init(48000.0)
  comp.setThreshold(-20.0)
  comp.setRatio(4.0)
  comp.setAttack(0.005)
  comp.setRelease(0.1)
  
  # Compress a loud signal
  let loud: cfloat = 1.5
  let compressed = comp.process(loud)
  echo "Loud signal ", loud, " compressed to ", compressed

main()
```

### Project 3: Synth Voice

```nim
import daisysp

proc main() =
  var osc: BlOsc
  var filter: MoogLadder
  
  osc.init(48000.0)
  filter.init(48000.0)
  
  osc.setFreq(440.0)  # A4 note
  osc.setAmp(0.5)
  
  filter.setFreq(1000.0)
  filter.setRes(0.7)
  
  # Generate 10 samples
  echo "Synth voice samples:"
  for i in 0..<10:
    var signal = osc.process()
    signal = filter.process(signal)
    echo "  ", signal

main()
```

## Understanding the Workflow

1. **Import**: `import daisysp`
2. **Declare**: `var myModule: ModuleName`
3. **Initialize**: `myModule.init(sampleRate)`
4. **Configure**: `myModule.setParameter(value)`
5. **Process**: `let output = myModule.process(input)`

## Common Patterns

### Real-time Processing Loop
```nim
var processor: SomeModule
processor.init(48000.0)

while audioIsRunning:
  let input = getAudioInput()
  let output = processor.process(input)
  sendAudioOutput(output)
```

### Buffer Processing
```nim
proc processBuffer(input: seq[cfloat]): seq[cfloat] =
  var effect: SomeModule
  effect.init(48000.0)
  
  result = newSeq[cfloat](input.len)
  for i in 0..<input.len:
    result[i] = effect.process(input[i])
```

### Effect Chain
```nim
var lpf: Tone
var dist: Fold
var reverb: ReverbSc

lpf.init(48000.0)
dist.init()
discard reverb.init(48000.0)

proc processChain(input: cfloat): cfloat =
  var sig = lpf.process(input)
  sig = dist.process(sig)
  
  var wetL, wetR: cfloat
  discard reverb.process(sig, sig, addr wetL, addr wetR)
  
  return (wetL + wetR) * 0.5
```

## Troubleshooting

### Error: "attempting to call undeclared routine"
- Make sure to `import daisysp`

### Error: "C compiler error"
- Use `nim cpp` not `nim c`
- Check that DaisySP source is in the correct location

### Error: "cannot find cassert"
- Ensure you're using C++ compiler (clang++ or g++)
- The nim.cfg file should have proper settings

### Unexpected Output Values
- Check that you initialized the module first
- Verify parameter ranges (see QUICKREF.md)
- Some modules need buffers (like Pluck)

## Next Steps

1. ✅ Run `nim cpp -r example.nim` to see all modules in action
2. ✅ Run `nim cpp -r advanced_example.nim` for buffer processing examples
3. ✅ Read `QUICKREF.md` for parameter ranges and patterns
4. ✅ Check the [DaisySP documentation](https://electro-smith.github.io/DaisySP/) for detailed module info
5. ✅ Build your own audio processing application!

## Learning Resources

- **Basic Examples**: `example.nim` - One example per module
- **Advanced Examples**: `advanced_example.nim` - Real-world scenarios
- **Quick Reference**: `QUICKREF.md` - Common patterns and parameters
- **API Docs**: [Official DaisySP Docs](https://electro-smith.github.io/DaisySP/)

## Questions?

- Check `README.md` for comprehensive documentation
- Look at example files for working code
- Visit the [DaisySP forum](https://forum.electro-smith.com/)

Happy audio processing! 🎵
