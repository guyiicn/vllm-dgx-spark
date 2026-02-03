# vLLM ARM64 CUDA 13.0 Build for DGX Spark

## Quick Rebuild
```bash
# 1. Clone vLLM v0.11.3
git clone --depth 1 --branch v0.11.3 https://github.com/vllm-project/vllm.git

# 2. Apply patched pyproject.toml
cp pyproject.toml.patched vllm/pyproject.toml

# 3. Build image
docker build -t vllm-arm64:cu130 .

# 4. Run
./start-vllm.sh
```

## Key Modifications
- torch == 2.9.0 (cu130)
- TORCH_CUDA_ARCH_LIST=12.1a (Blackwell GB10)
- CUDA 13.0.1 base image

## Hardware
- NVIDIA DGX Spark (ASUS GX10)
- NVIDIA GB10 GPU (Blackwell)
- ARM64 architecture

