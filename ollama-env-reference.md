# Ollama Environment Variables -- Practical Reference

## 🧠 Core Performance Variables

### OLLAMA_NUM_PARALLEL

**What it controls:**\
How many requests Ollama can process at the same time.

**What it is for:**\
- Handling multiple users or simultaneous API calls\
- Increasing overall throughput in server scenarios

**Important:**\
- ❌ Does NOT make a single request faster\
- ✅ Allows multiple requests to run concurrently\
- Higher value = more RAM usage

Default: `1`

------------------------------------------------------------------------

### OLLAMA_MAX_LOADED_MODELS

**What it controls:**\
How many models stay loaded in memory at once.

**What it is for:**\
- Fast switching between models\
- Avoiding reload time when switching models

**Important:**\
- Each loaded model consumes full RAM\
- Lower value = less memory usage\
- Does NOT speed up one model --- only affects multi-model usage

Default: `3`

------------------------------------------------------------------------

### OLLAMA_KEEP_ALIVE

**What it controls:**\
How long a model remains in memory after finishing a request.

**What it is for:**\
- Avoiding reload delays\
- Improving response time for repeated use

Options: - `0` → unload immediately\
- `10m` → keep for 10 minutes\
- `-1` → never unload

**Important:**\
- Longer = faster repeated requests\
- Shorter = lower memory usage\
- Does NOT make inference faster --- just avoids reload time

------------------------------------------------------------------------

## 🎮 GPU Configuration

### OLLAMA_GPU_OVERHEAD

**What it controls:**\
How much GPU memory is reserved for system operations.

**What it is for:**\
- Preventing GPU out-of-memory crashes\
- Stabilizing GPU model loading

Value is in bytes.

------------------------------------------------------------------------

### CUDA_VISIBLE_DEVICES

**What it controls:**\
Which NVIDIA GPUs Ollama is allowed to use.

**What it is for:**\
- Multi-GPU setups\
- Isolating GPUs for different workloads

Examples: - `0` → use first GPU only\
- `0,1` → use multiple GPUs

------------------------------------------------------------------------

### OLLAMA_GPU_LAYERS

**What it controls:**\
How many model layers are offloaded to GPU.

**What it is for:**\
- Increasing GPU acceleration\
- Reducing CPU load

Higher value = more GPU usage.

------------------------------------------------------------------------

### HSA_OVERRIDE_GFX_VERSION

**What it controls:**\
Forces AMD GPU compatibility version.

**What it is for:**\
- Fixing ROCm compatibility issues

------------------------------------------------------------------------

## 🌐 Network & Access

### OLLAMA_HOST

**What it controls:**\
Where Ollama binds (IP and port).

**What it is for:**\
- Allowing network access\
- Restricting access to localhost

Examples: - `127.0.0.1:11434` → local machine only\
- `0.0.0.0:11434` → accessible from other devices
