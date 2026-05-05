# Claude Code + Conda Setup Template

Portable Claude Code configuration for automatic conda environment activation across any machine.

## Quick Start

1. **Clone the repository:**
   ```bash
   git clone https://github.com/amdsjsira/claude_setup.git
   cd claude_setup
   ```

2. **Verify setup:**
   ```powershell
   powershell -ExecutionPolicy Bypass -File .claude/setup.ps1
   ```

3. **Start Claude:**
   ```bash
   claude
   ```

You should see: `✓ Conda base environment activated from <path>`

## Features

- **Automatic conda environment activation** when using Claude Code
- **Cross-machine compatibility** with auto-detection of conda installations
- **Works in both CLI and VSCode extension**
- **Zero configuration** on new machines (just needs conda installed)

## What This Does

When you start Claude Code in a directory with this configuration:
1. Automatically searches for conda in standard locations
2. Activates the `base` environment
3. Configures PATH for Python and conda tools
4. Works identically across CLI and VSCode extension

See [.claude/README.md](.claude/README.md) for detailed setup instructions.

## Project Structure

```
.
├── .claude/              # Claude Code configuration
│   ├── settings.json     # Auto-detecting conda setup
│   ├── setup.ps1         # Verification script
│   └── README.md         # Setup documentation
├── .gitignore            # Ignore build artifacts and local settings
└── README.md             # This file
```

## Use in Your Projects

Copy the `.claude/` folder to any project where you want automatic conda activation with Claude Code.

## Requirements

- **Conda** (miniforge3, miniconda3, or anaconda3)
- **Claude Code** (CLI or VSCode extension)

## License

This is a template project. Use freely!
