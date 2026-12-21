# Agent - Hermes

Example of an Agent that the builds a custom image to run in OpenShell
Includes specific skills to create an agent "persona"

## Process

```sh
docker build -t hermes-openshell:local .

openshell sandbox create \
  --name hermes-sandbox \
  --from hermes-openshell:local \
  --policy policy.yaml \
  --forward 8080 \
  -- /opt/hermes/.venv/bin/hermes gateway run
```


## References

- [OpenShell Dockerfile](https://github.com/ai-openshell/openshell/blob/main/examples/bring-your-own-container/Dockerfile)