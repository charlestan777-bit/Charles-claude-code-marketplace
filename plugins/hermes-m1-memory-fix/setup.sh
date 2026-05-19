#!/usr/bin/env bash
# setup.sh — one-shot fix for Hermes "no memory" on M1
# Run from the plugin directory: bash setup.sh

set -euo pipefail

MODEL_NAME="hermes-memory"
MODELFILE="$(dirname "$0")/Modelfile"

# ── sanity checks ────────────────────────────────────────────────────────────

if ! command -v ollama &>/dev/null; then
  echo "ERROR: ollama not found. Install it from https://ollama.com first."
  exit 1
fi

if ! ollama list 2>/dev/null | grep -q hermes3; then
  echo "Pulling hermes3 base model (this may take a few minutes)…"
  ollama pull hermes3
fi

# ── detect available RAM and tune num_ctx ────────────────────────────────────

RAM_GB=$(( $(sysctl -n hw.memsize 2>/dev/null || echo 0) / 1073741824 ))

if [[ $RAM_GB -ge 16 ]]; then
  echo "Detected ${RAM_GB} GB RAM — setting num_ctx to 16384"
  sed "s/PARAMETER num_ctx 8192/PARAMETER num_ctx 16384/" "$MODELFILE" > /tmp/Modelfile.tuned
else
  echo "Detected ${RAM_GB} GB RAM — keeping num_ctx at 8192"
  cp "$MODELFILE" /tmp/Modelfile.tuned
fi

# ── create the model ─────────────────────────────────────────────────────────

echo "Creating Ollama model '${MODEL_NAME}'…"
ollama create "$MODEL_NAME" -f /tmp/Modelfile.tuned
rm /tmp/Modelfile.tuned

echo ""
echo "Done! Start a session with memory:"
echo "  ollama run ${MODEL_NAME}"
echo ""
echo "Or use the API with conversation history:"
echo "  curl http://localhost:11434/api/chat -d '{"
echo "    \"model\": \"${MODEL_NAME}\","
echo "    \"messages\": [{\"role\": \"user\", \"content\": \"Hello!\"}]"
echo "  }'"
