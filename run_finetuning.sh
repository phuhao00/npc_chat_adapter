#!/bin/bash

# 使用 mlx-lm 进行 LoRA 微调
# 建议模型: mlx-community/Qwen2.5-3B-Instruct-4bit (适合 16GB 内存)

export HF_ENDPOINT=https://hf-mirror.com

/Users/tutu/Downloads/npc/.venv/bin/python -m mlx_lm lora \
    --model mlx-community/Qwen2.5-3B-Instruct-4bit \
    --train \
    --data /Users/tutu/Downloads/npc/data \
    --iters 200 \
    --batch-size 1 \
    --learning-rate 1e-5 \
    --steps-per-report 10 \
    --steps-per-eval 50 \
    --save-every 50 \
    --adapter-path /Users/tutu/Downloads/npc/adapters
