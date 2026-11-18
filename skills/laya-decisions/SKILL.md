---
name: laya-decisions
description: Run fast local typed decisions (multiple choice, rubric scoring, true/false) with calibrated probabilities using laya-mlx on Apple Silicon. Use when a task needs many quick constrained judgments such as routing, triage, scoring, or yes/no gating, without generating text or calling a cloud API.
---

# Laya Decisions

Laya answers constrained questions (pick an option, score against a rubric, judge true or
false) in one bidirectional forward pass with calibrated probabilities. It generates no
tokens. Runs locally on Apple Silicon via MLX; ~13 ms per short question (English 421M),
~7 ms multilingual (322M).

- Package: installed in the venv `/Users/bhaveshkumar/Documents/Skills/.venvs/laya-mlx`
- Source/docs: `/Users/bhaveshkumar/Documents/Skills/laya-mlx` (full API in `docs/USAGE.md`)

## Python API

Run with `/Users/bhaveshkumar/Documents/Skills/.venvs/laya-mlx/bin/python` (plain `python3` does not have the package). The first call downloads the checkpoint from Hugging Face; afterwards inference is fully local.

```python
import laya_mlx as laya

agent = laya.load("aac6fef/laya-multilingual-mlx")  # or aac6fef/laya-mlx (English, 512 ctx)
result = agent.predict(
    "I was billed twice. Please refund the duplicate.",   # state: text, dict, or conversation list
    {
        "department": {
            "type": "choice",
            "instructions": "Which department should handle this request?",
            "criteria": {                        # label -> description; described options beat bare labels
                "billing": "Payments, invoices, refunds, and duplicate charges.",
                "technical": "Broken features, errors, and product troubleshooting.",
            },
        },
        "refund": {"type": "noul", "instructions": "Does the customer ask for money back?"},
    },
)
print(result["answers"]["department"]["choice"])   # "billing" (+ probabilities/confidence fields)
```

Question types: `choice` (options → probability per option), `score` (ordered rubric
levels → per-level probability + expected level), `noul` (yes/no → P(true)).

Useful options: `predict_batch` for repeated schemas, `predict_shortlist` /
`predict_tournament` for large choice sets, `min_confidence=` to flag low-confidence
answers, `compile=True` / `cache_prompts=True` for throughput.

## CLI

```bash
/Users/bhaveshkumar/Documents/Skills/.venvs/laya-mlx/bin/laya-mlx predict --model aac6fef/laya-multilingual-mlx --input questions.json
```

## Checkpoints

| Model | Params | Context | Use |
|---|---|---|---|
| `aac6fef/laya-mlx` | 421M | 512 | English |
| `aac6fef/laya-multilingual-mlx` | 322M | 1024 | Multilingual input |
| `aac6fef/laya-typed-decisions-mlx` | 421M | 1024 | Upstream typed-decisions workflows |

Context (512/1024) counts instructions, options and state together — keep states short.
Confidence is calibrated but does not guarantee accuracy on a new task.

When to reach for this: batches of small constrained judgments (ticket routing, rubric
scoring, safety gates, game decisions). Not for open-ended generation or reasoning.
