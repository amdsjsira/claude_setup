# Claude Code + Conda Setup

This project automatically activates the conda `base` environment when you start Claude.

## Setup on New Machine

1. **Install conda** (if not already installed):
   - Download: https://github.com/conda-forge/miniforge

2. **Clone this repository:**
   ```bash
   git clone <your-repo>
   cd <your-repo>
   ```

3. **Verify setup:**
   ```powershell
   powershell -ExecutionPolicy Bypass -File .claude/setup.ps1
   ```

4. **Start Claude:**
   ```bash
   claude
   ```

You should see: `✓ Conda base environment activated from <path>`

## How It Works

When Claude starts, it automatically:
- Searches for conda in standard locations
- Activates the `base` environment  
- Configures PATH and environment variables

## Troubleshooting

**Conda not found?** Install miniforge3 to one of these locations:
- `%USERPROFILE%\AppData\Local\miniforge3`
- `%USERPROFILE%\miniconda3`
- `C:\ProgramData\miniforge3`

**Need a different environment?** Change `CONDA_DEFAULT_ENV` in `settings.json`

**Custom conda location?** Create `.claude/settings.local.json`:
```json
{
  "env": {
    "CONDA_PREFIX": "C:\\your\\custom\\path"
  }
}
```
