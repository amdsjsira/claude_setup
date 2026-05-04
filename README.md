# HelloWorld C++ Project

A simple C++ HelloWorld application configured for development with Claude Code and conda.

## Quick Start

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd "Claude learning"
   ```

2. **Verify setup:**
   ```powershell
   powershell -ExecutionPolicy Bypass -File .claude/setup.ps1
   ```

3. **Build and run:**
   ```bash
   build_and_run.bat
   # or
   powershell -File build_and_run.ps1
   ```

## Features

- **Automatic conda environment activation** when using Claude Code
- **Cross-machine compatibility** with auto-detection of conda installations
- **Build scripts** for quick compilation and execution
- **Visual Studio project files** for IDE development

## Claude Code Integration

This project includes Claude Code configuration that automatically:
- Detects and activates the conda `base` environment
- Configures PATH for Python and conda tools
- Works consistently across CLI and VSCode extension

See [.claude/README.md](.claude/README.md) for detailed setup instructions.

## Project Structure

```
.
├── .claude/              # Claude Code configuration
│   ├── settings.json     # Auto-detecting conda setup
│   ├── setup.ps1         # Verification script
│   └── README.md         # Setup documentation
├── HelloWorld.cpp        # Main C++ source
├── HelloWorld.sln        # Visual Studio solution
├── HelloWorld.vcxproj    # VS project file
└── build_and_run.bat     # Build script
```

## Requirements

- **Conda** (miniforge3, miniconda3, or anaconda3)
- **Visual Studio Build Tools** or MSVC compiler
- **Claude Code** (optional, for AI-assisted development)

## License

This is a learning project.
