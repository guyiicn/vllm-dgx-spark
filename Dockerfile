# vLLM for DGX Spark - CUDA 13.0 + ARM64 + GB10 (按照指南)
FROM nvcr.io/nvidia/cuda:13.0.1-cudnn-devel-ubuntu24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TORCH_CUDA_ARCH_LIST="12.1a"
ENV TRITON_PTXAS_PATH=/usr/local/cuda/bin/ptxas
ENV VLLM_ALLOW_RUNTIME_LORA_UPDATING=1
ENV MAX_JOBS=16
ENV VLLM_TARGET_DEVICE=cuda

# 安装系统依赖
RUN apt-get update && apt-get install -y --no-install-recommends     python3.12 python3.12-venv python3.12-dev python3-pip     cmake ninja-build build-essential git     && rm -rf /var/lib/apt/lists/*

# 创建虚拟环境
RUN python3.12 -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

RUN pip install --no-cache-dir --upgrade pip setuptools wheel

# 按照指南安装 PyTorch cu130
RUN pip install --no-cache-dir     torch==2.9.0 torchvision==0.24.0 torchaudio==2.9.0     --index-url https://download.pytorch.org/whl/cu130

# 安装 transformers (vLLM 兼容版本)
RUN pip install --no-cache-dir 'transformers>=4.56.0' 'tokenizers>=0.21.1'

# 安装构建依赖
RUN pip install --no-cache-dir cmake ninja pybind11 setuptools wheel setuptools_scm

# 复制 vLLM 源码 (已修复 pyproject.toml)
COPY vllm /build/vllm

WORKDIR /build/vllm

# 按照指南编译安装 vLLM (使用普通安装，不是可编辑安装)
RUN pip install --no-cache-dir --no-build-isolation .

WORKDIR /workspace
EXPOSE 8000

ENTRYPOINT ["python", "-m", "vllm.entrypoints.openai.api_server"]
CMD ["--help"]
