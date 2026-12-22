# Agent Router setup

## Components

- [Built on Envoy](https://builtonenvoy.io/docs/getting-started/)

- [Agent Router](https://theagentrouter.ai/)
    - [docker cli](https://hub.docker.com/r/envoyproxy/ai-gateway-cli/tags)
    - [install cli](https://theagentrouter.ai/docs/cli/aigwinstall)
    `podman pull envoyproxy/ai-gateway-cli:latest`


## Configuration Example

```sh
openshell profile lint -f provider-agentrouter.yaml
openshell profile import -f provider-agentrouter.yaml
AGENTROUTER_API_KEY="sk-your-key" openshell provider create --name agentrouter --type agentrouter --from-existing
```

## Install

```sh
brew install boe
```

## Testing

```sh
printf '%s' "$NVIDIA_API_KEY" > /tmp/nvidia-api-key

boe run --extension switchyard \
  --cluster integrate.api.nvidia.com:443 \
  --config '{
    "decision_targets": {
      "nemotron_decision": {
        "format": "system_one",
        "model": "nvidia/nemotron-3.5-decision-8b",
        "cluster": "integrate.api.nvidia.com:443",
        "authority": "integrate.api.nvidia.com",
        "api_key": { "file": "/tmp/nvidia-api-key" }
      }
    },
    "virtual_models": [
      {
        "name": "smart",
        "targets": {
          "strong": "openai/gpt-4o",
          "weak": "z-ai/glm-5.2"
        },
        "default_model": "openai/gpt-4o",
        "algorithm": {
          "type": "llm_classifier",
          "mode": "capability",
          "classifier_target": "nemotron_decision",
          "strong_target": "strong",
          "weak_target": "weak",
          "base_threshold": 0.5,
          "threshold_step": 0.1,
          "classify_trigger": "new_session",
          "message_hash_fallback": true
        }
      }
    ]
  }'

```

or

```sh
CFG_PATH=~/Documents/GitHub/nemo-agent-validation/agent-router/switchyard/boe.json
boe run \
  --extension switchyard \
  --cluster integrate.api.nvidia.com:443 \
  --config "$(jq -c . "$CFG_PATH")"
```


## Todo

- [ ] build of `AgentRouter` with switchyard configuration
    - [ ] test files for successful routing