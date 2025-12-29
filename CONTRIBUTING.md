# Contributing to DaisySP Nim

Thank you for your interest in contributing to DaisySP Nim!

## How to Contribute

### Reporting Issues

- Check if the issue already exists
- Provide a minimal reproducible example
- Include your Nim and C++ compiler versions
- Specify your operating system

### Code Contributions

1. **Fork the repository**
2. **Create a feature branch**: `git checkout -b feature/my-feature`
3. **Make your changes**
4. **Test your changes**: `nimble test`
5. **Commit with clear messages**: `git commit -m "Add: new feature description"`
6. **Push to your fork**: `git push origin feature/my-feature`
7. **Create a Pull Request**

## Development Setup

```bash
# Clone with submodules
git clone --recursive https://github.com/Brokezawa/daisysp_nim.git
cd daisysp_nim

# Run tests
nimble test

# Run examples
nimble example
nimble comprehensive

# Generate documentation
nimble docs
```

## Code Style

- Follow Nim's standard naming conventions
- Use camelCase for proc names (following DaisySP convention)
- Document all public APIs with doc comments
- Keep line length under 100 characters where reasonable

## Testing

Before submitting a PR:

```bash
# Run all tests
nimble test

# Test specific examples
nim cpp -r --hints:off examples/example.nim
nim cpp -r --hints:off tests/test_mit.nim
nim cpp -r --hints:off tests/test_dsp_utils.nim
```

## Adding New Modules

When adding new DaisySP modules:

1. Check the module's license (LGPL or MIT)
2. Add to appropriate wrapper file (`daisysp_lgpl.nim` or `daisysp_mit.nim`)
3. Add corresponding `.cpp` file with `{.compile.}` pragma if not header-only
4. Create a test/example demonstrating the module
5. Update documentation and CHANGELOG

### Template for New Module

```nim
type
  ModuleName* {.importcpp: "daisysp::ModuleName", header: "Category/modulename.h".} = object

proc init*(self: var ModuleName, sampleRate: cfloat) {.importcpp: "Init".}
proc process*(self: var ModuleName, input: cfloat): cfloat {.importcpp: "Process".}
# ... other methods
```

## License Compliance

- LGPL modules must go in `daisysp_lgpl.nim`
- MIT modules must go in `daisysp_mit.nim`
- Maintain clear license attribution
- Update `LICENSE.md` if needed

## Documentation

- Update `README.md` for new features
- Add entries to `CHANGELOG.md`
- Include examples in `examples/` directory
- Generate docs with `nimble docs`

## Pull Request Process

1. Ensure all tests pass
2. Update documentation
3. Add CHANGELOG entry
4. Request review from maintainers
5. Address review feedback

## Questions?

Open an issue for discussion or ask in the PR.

## Code of Conduct

- Be respectful and inclusive
- Welcome newcomers
- Focus on constructive feedback
- Help others learn

Thank you for contributing! 🎉
