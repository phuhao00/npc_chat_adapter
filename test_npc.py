from mlx_lm import load, generate

def test_npc(prompt):
    model_path = "mlx-community/Qwen2.5-3B-Instruct-4bit"
    adapter_path = "adapters"
    
    print(f"Loading model and adapters from {adapter_path}...")
    model, tokenizer = load(model_path, adapter_path=adapter_path)
    
    full_prompt = f"玩家：{prompt} NPC："
    
    print(f"Prompt: {full_prompt}")
    response = generate(model, tokenizer, prompt=full_prompt, verbose=True, max_tokens=100)
    return response

if __name__ == "__main__":
    user_input = "你是谁？"
    test_npc(user_input)
