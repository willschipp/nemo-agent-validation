# Agent Training

- [Nvidia AutoFA](https://github.com/NVIDIA/AutoFA.git)

## Requirements

- git clone
- Codex or Claude

### Installation

```sh
# UV
curl -LsSf https://astral.sh/uv/install.sh | sh

# Clone
git clone https://github.com/NVIDIA/AutoFA.git
cd AutoFA
uv sync --python 3.12 --inexact
uv run --no-sync autofa
```

