# Agent Skills


## MLFlow Skills Registry

- based on [MLFlow](https://mlflow.org/docs/latest/genai/skill-registry/)
- requires `OpenShell` agent to have "access" to MLFlow

### OpenShell Policy

- allow python to access the endpoint

```sh
openshell policy update mlflow-skills \
 --add-endpoint "$MLFLOW_ROUTE:443" \
 --binary /sandbox/.venv/bin/python3 \
 --wait
```

```sh
openshell sandbox create \
  --name mlflow-demo \
  --env MLFLOW_TRACKING_URI="https://$MLFLOW_ROUTE" \
  --env MLFLOW_TRACKING_TOKEN="$(oc whoami -t)" \
  --env MLFLOW_TRACKING_INSECURE_TLS=true \
  --env MLFLOW_WORKSPACE=default
```

```python
import mlflow

path = mlflow.genai.pull("skills:/code-review/1", destination="./downloaded-review")
```