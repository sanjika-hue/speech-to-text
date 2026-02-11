#!/bin/bash
# RunPod Deployment Script for Whisper Live Translate
# Run this on your RunPod instance after cloning the repo

set -e

echo "=== Whisper Live Translate - RunPod Deployment ==="

# Install uv if not present
if ! command -v uv &> /dev/null; then
    echo "[1/4] Installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
else
    echo "[1/4] uv already installed"
fi

# Create project directory
DEPLOY_DIR="/workspace/whisper_live"
mkdir -p "$DEPLOY_DIR"

# Copy files
echo "[2/4] Setting up project..."
cp server.py index.html requirements.txt "$DEPLOY_DIR/"
cd "$DEPLOY_DIR"

# Create venv and install dependencies
echo "[3/4] Creating virtual environment and installing dependencies..."
uv venv
source .venv/bin/activate
uv pip install -r requirements.txt

# Download model ahead of time
echo "[4/4] Pre-downloading Whisper medium model..."
python3 -c "
from faster_whisper import WhisperModel
print('Downloading medium model...')
model = WhisperModel('medium', device='auto', compute_type='auto')
print('Model downloaded successfully!')
"

echo ""
echo "=== Deployment Complete ==="
echo "Run the server with:"
echo "  cd /workspace/whisper_live"
echo "  source .venv/bin/activate"
echo "  python server.py"
echo ""
echo "Then open http://<your-pod-ip>:8000 in your browser"
