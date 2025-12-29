# Package

version       = "1.0.0"
author        = "Maxime Sidibe <maximesidibe@hotmail.fr>"
description   = "Nim wrapper for DaisySP DSP library"
license       = "MIT"
srcDir        = "."
skipDirs      = @["DaisySP", "examples", "tests"]

# Dependencies

requires "nim >= 1.6.0"

# Tasks

task test, "Run all tests":
  exec "nim cpp -r --hints:off tests/test_mit.nim"
  exec "nim cpp -r --hints:off tests/test_dsp_utils.nim"
  exec "nim cpp -r --hints:off examples/example.nim"

task example, "Run the basic LGPL example":
  exec "nim cpp -r --hints:off examples/example.nim"

task comprehensive, "Run comprehensive example with all modules":
  exec "nim cpp -r --hints:off examples/comprehensive_example.nim"

task docs, "Generate documentation":
  exec "nim doc --project --index:on --outdir:docs daisysp.nim"
  exec "nim doc --project --index:on --outdir:docs daisysp_lgpl.nim"
  exec "nim doc --project --index:on --outdir:docs daisysp_mit.nim"
