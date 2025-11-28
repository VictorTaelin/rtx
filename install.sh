#!/bin/bash
set -e

BIN_DIR="${HOME}/.local/bin"
mkdir -p "$BIN_DIR"

cp rtx cuda "$BIN_DIR/"
chmod +x "$BIN_DIR/rtx" "$BIN_DIR/cuda"

# Add SSH config for rtx5090 if not present
if ! grep -q "Host rtx5090" ~/.ssh/config 2>/dev/null; then
    mkdir -p ~/.ssh/sockets
    cat >> ~/.ssh/config << 'EOF'

Host rtx5090
    HostName 0.0.0.0
    Port 22
    User root
    IdentityFile ~/.ssh/id_ed25519
    IdentitiesOnly yes
    StrictHostKeyChecking no
    ControlMaster auto
    ControlPath ~/.ssh/sockets/%r@%h-%p
    ControlPersist 600
EOF
    echo "Added rtx5090 to ~/.ssh/config"
fi

echo "Installed rtx and cuda to $BIN_DIR"
echo ""
echo "Setup:"
echo "  1. Add your RunPod API key to ~/.config/runpod.token"
echo "  2. Ensure $BIN_DIR is in your PATH"
echo ""
echo "Usage:"
echo "  rtx start   - Start pod and update SSH config"
echo "  rtx stop    - Stop pod"
echo "  rtx status  - Show pod status"
echo "  cuda <file> - Compile and run CUDA file on pod"
