---
description: Diagnose and fix Hermes losing conversation memory on M1 Macs running Ollama
disable-model-invocation: true
---

Apply the Hermes M1 memory fix from this plugin.

## What "no memory" actually means

Ollama's default `num_ctx` is 2048 tokens. Hermes fills that window in a few
exchanges, then silently drops the oldest turns — making it appear to forget
everything. This is not a model bug; it is an under-configured context window.

## Fix steps

1. **One-shot setup** (recommended):
   ```bash
   bash plugins/hermes-m1-memory-fix/setup.sh
   ```
   The script auto-detects your RAM, sets `num_ctx` to 8192 (8 GB M1) or
   16384 (16 GB+), pulls the base model if needed, and registers
   `hermes-memory` with Ollama.

2. **Manual Modelfile** (if you want control):
   ```bash
   ollama create hermes-memory -f plugins/hermes-m1-memory-fix/Modelfile
   ollama run hermes-memory
   ```

3. **Env-var override** (no Modelfile needed, per session):
   ```bash
   OLLAMA_NUM_CTX=8192 ollama run hermes3
   ```

## API usage — keep history yourself

The `/api/generate` endpoint is stateless. Use `/api/chat` and pass the
full `messages` array every time:

```bash
curl http://localhost:11434/api/chat -d '{
  "model": "hermes-memory",
  "messages": [
    {"role": "user", "content": "My name is Alice."},
    {"role": "assistant", "content": "Nice to meet you, Alice!"},
    {"role": "user", "content": "What is my name?"}
  ]
}'
```

## RAM guidance

| M1 RAM | Safe num_ctx |
|--------|-------------|
| 8 GB   | 8 192       |
| 16 GB  | 16 384      |
| 32 GB  | 32 768      |

Do not exceed ~half your total RAM in context tokens or macOS will start
swapping, which defeats the purpose on Apple Silicon.
