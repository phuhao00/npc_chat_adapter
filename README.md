# NPC 对话微调项目手册 (MacBook M5 专用)

本项目基于 Apple Silicon 优化的 **MLX** 框架，允许在 16GB 内存环境下快速微调游戏 NPC。

## 1. 流程概览

1.  **准备环境**: 安装适配 Apple Silicon 的 MLX 运行环境。
2.  **准备数据**: 编写 NPC 对话数据集 (`data/train.jsonl`)。
3.  **运行微调**: 使用 LoRA 技术训练生成个性化适配器 (`adapters/`)。
4.  **效果测试**: 加载模型和适配器进行实时对话验证。

---

## 2. 快速开始

### 步骤 A：准备数据
编辑 `data/train.jsonl`，每行代表一条对话：
```json
{"text": "玩家：你好。 NPC：愿圣光指引你的道路，旅行者。"}
```

### 步骤 B：启动微调
执行预设脚本启动 LoRA 训练：
```bash
./run_finetuning.sh
```
*该脚本已配置镜像加速，并针对 M5 芯片优化了 Batch Size。*

### 步骤 C：对话测试
执行测试脚本，直接查看微调后的 NPC 表现：
```bash
/Users/tutu/Downloads/npc/.venv/bin/python test_npc.py
```

---

## 3. 项目结构说明

- `data/`: 存放训练数据 (`train.jsonl`) 和验证数据 (`valid.jsonl`)。
- `adapters/`: 存储微调后的权重文件（NPC 的性格灵魂）。
- `run_finetuning.sh`: 微调启动脚本，包含模型路径和训练超参数。
- `test_npc.py`: 推理测试脚本。

---

## 4. 针对 16GB 内存的优化建议

- **模型选择**: 推荐使用 `Qwen2.5-3B-Instruct-4bit`。它在占据极小内存的情况下，对话逻辑依然保持优秀。
- **显存保护**: 微调时建议关闭 Chrome、Final Cut Pro 等占用显存较高的应用，以获得最快训练速度。
- **迭代次数**: 默认设为 200。若发现 NPC 说话重复严重，可减少 `iters`；若 NPC 依旧保持原样，可增加到 500。
