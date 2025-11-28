# rtx

CLI tools for managing RunPod GPU instances and running CUDA files.

## Install

```bash
./install.sh
```

## Setup

1. Get your RunPod API key from https://www.runpod.io/console/user/settings
2. Save it to `~/.config/runpod.token`
3. Ensure `~/.local/bin` is in your PATH

## Usage

### rtx

Manage your RunPod instance:

```bash
rtx start   # Start pod, wait for it, update SSH config
rtx stop    # Stop pod (with confirmation)
rtx status  # Show pod name, status, and SSH info
```

After `rtx start`, you can SSH directly:

```bash
ssh rtx5090
```

### cuda

Compile and run CUDA files on the pod:

```bash
cuda myfile.cu        # Compile and run
cuda myfile.cu arg1   # Pass arguments to the program
```

Features:
- Caches compiled binaries (only recompiles when source changes)
- Uses SSH ControlMaster for fast repeated runs (~1s after first connection)

## Requirements

- curl
- python3
- SSH key at `~/.ssh/id_ed25519`
