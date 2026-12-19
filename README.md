# Freehand Demo Project

A simple demo project showing [Microsoft Freehand](https://github.com/microsoft/Freehand) agent harness running on Windows via WSL2 with NVIDIA NIM API.

## Quick Start

```bash
# Run freehand in WSL2
wsl.exe -d Ubuntu24 -- bash -c "
  export NVIDIA_API_KEY='your-nvidia-api-key'
  source \$HOME/.local/bin/env
  cd /mnt/c/your/project
  freehand --provider openai-chat --api-base https://integrate.api.nvidia.com/v1 --api-key-env NVIDIA_API_KEY --model moonshotai/kimi-k3.1-pro -p 'your task here'
"
```

## Project Structure

- `test.sh` - Simple test script
- `freehand-test.sh` - Wrapper to run freehand tasks
