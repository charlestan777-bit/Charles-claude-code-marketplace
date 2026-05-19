# hermes-m1-memory-fix

Fix for Hermes appearing "memoryless" when run via Ollama on Apple M1/M2/M3 Macs.

## Root cause

Ollama's default context window (`num_ctx`) is **2048 tokens**. A typical
back-and-forth exchange uses that up in a handful of turns, after which
Ollama silently truncates the oldest messages. The model isn't broken —
it literally cannot see what you said earlier because it was evicted from
the context window.

## Quick fix

```bash
bash setup.sh
ollama run hermes-memory
```

That's it. The script:
1. Detects your RAM (8 GB → 8192 ctx, 16 GB+ → 16384 ctx)
2. Pulls `hermes3` if not already downloaded
3. Registers a new Ollama model called `hermes-memory` with the larger window

## Manual fix (no script)

```bash
ollama create hermes-memory -f Modelfile
ollama run hermes-memory
```

Edit `Modelfile` to change `num_ctx` before running if you want a custom value.

## API users

Always use `/api/chat` (not `/api/generate`) and pass the full message history
in the `messages` array. See `skills/fix-hermes-memory/SKILL.md` for examples.

## Files

| File | Purpose |
|------|---------|
| `Modelfile` | Ollama model definition with tuned `num_ctx` |
| `setup.sh` | Auto-detect RAM, create `hermes-memory` model |
| `skills/fix-hermes-memory/SKILL.md` | Claude Code skill with detailed guidance |
