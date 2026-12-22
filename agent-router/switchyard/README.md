# Dockerfile build

```sh
IMAGE="ghcr.io/tetratelabs/built-on-envoy/extension-switchyard:0.1.8"
# ARCH="$(podman version --format '{{.Server.Arch}}')"
ARCH="arm64"
RUST_VERSION="$(sed -ne 's/^channel = "\(.*\)"/\1/p' "./rust-toolchain.toml")"

podman buildx build --load  \
  --platform "linux/${ARCH}" \
  --tag "${IMAGE}" \
  --build-arg RUST_VERSION="${RUST_VERSION}" \
  --build-arg EXTENSION_PATH=switchyard \
  --file "./Dockerfile.rust" .

kind load docker-image --name dev-cluster "${IMAGE}"
```