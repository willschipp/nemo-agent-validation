# Kind

```sh
brew install kind kubectl helm

# Create the VM with rootful privileges enabled
podman machine init --cpus=4 --memory=6144 --rootful

# Start the Podman machine
podman machine start

# start the cluster
kind create cluster --name dev-cluster

# install helm
```


## Testing

```sh
export GATEWAY_URL=$(kubectl get gateway/envoy-ai-gateway-basic -o jsonpath='{.status.addresses[0].value}')
