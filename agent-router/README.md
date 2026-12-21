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