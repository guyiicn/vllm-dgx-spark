#!/bin/bash
# Start vLLM server with Qwen2.5-7B-Instruct

MODEL_NAME="Qwen/Qwen2.5-7B-Instruct"
HF_CACHE="/root/.cache/huggingface"

docker run -d   --name vllm-server   --gpus all   --shm-size=16g   -p 8000:8000   -v /home/guyii/models/hf-cache:$HF_CACHE   -e HF_HOME=$HF_CACHE   -e HUGGING_FACE_HUB_TOKEN="${HF_TOKEN}"   vllm-arm64:cu130   python -m vllm.entrypoints.openai.api_server     --model $MODEL_NAME     --host 0.0.0.0     --port 8000     --max-model-len 8192     --dtype auto     --trust-remote-code     --gpu-memory-utilization 0.85

echo 'Container started. Check logs with: docker logs -f vllm-server'
