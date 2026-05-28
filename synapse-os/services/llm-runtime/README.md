# llm-runtime

Local LLM runtime for Synapse OS. **llama.cpp** under the hood with an
**Ollama-compatible HTTP API** exposed on a local UDS for the synthesizer
and the miner (embedding mode).

## Model defaults

| Hardware tier             | Model                                      | Quantization |
| ------------------------- | ------------------------------------------ | ------------ |
| CPU-only laptop           | Qwen2.5-Coder 7B                           | Q4_K_M       |
| GPU ≥ 8 GB VRAM           | Qwen2.5-Coder 14B or DeepSeek-Coder 14B    | Q4_K_M       |
| Capable workstation       | 30B+ MoE                                   | Q4_K_M       |
| Embeddings (always-on)    | bge-small / nomic-embed-text               | Q8_0         |

Model weights are not vendored in the repo — a fetcher pins them by hash
into the Nix store so the closure remains reproducible without
redistributing weights whose licenses preclude it.

## Endpoints (Ollama-compatible)

- `POST /api/generate` — code generation for the synthesizer
- `POST /api/embeddings` — embeddings for the miner (intent clustering)
- `GET  /api/tags` — installed models
