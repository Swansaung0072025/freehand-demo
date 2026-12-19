#!/bin/bash
# Run freehand task in WSL2 with NVIDIA NIM
# Usage: ./freehand-test.sh "your prompt here"

PROMPT="${1:-run test.sh and tell me the output}"

wsl.exe -d Ubuntu24 -- bash -c "
  export NVIDIA_API_KEY='\${NVIDIA_API_KEY:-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}'
  source \$HOME/.local/bin/env
  cd /mnt/c/tmp/freehand-demo
  freehand --provider openai-chat --api-base https://integrate.api.nvidia.com/v1 --api-key-env NVIDIA_API_KEY --model moonshotai/kimi-k3.1-pro -p '$PROMPT'
"
