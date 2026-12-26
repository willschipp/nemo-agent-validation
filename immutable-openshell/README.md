# Immutable OpenShell

## Goal

- `OpenShell` using a 'immutable' gateway that contains fixed templates

## Base OpenShell

`curl -LsSf https://raw.githubusercontent.com/ai-openshell/openshell/main/install.sh | sh`


## Notes

- OpenShell on Mac OS X with Podman requires separate, distinct driver build pot 0.1.13
    - clone the `desktop` repo and build the podman drivers
    ```sh
    git clone https://github.com/ai-openshell/desktop.git
    cd desktop
    brew install z3
    export Z3_SYS_Z3_HEADER="$(brew --prefix z3)/include/z3.h"
    export Z3_LIBDIR="$(brew --prefix z3)/lib"
    export LIBRARY_PATH="$(brew --prefix z3)/lib${LIBRARY_PATH:+:$LIBRARY_PATH}"
    export RUSTFLAGS="${RUSTFLAGS:+$RUSTFLAGS }-L native=$(brew --prefix z3)/lib"    
    cargo build --release -p openshell-driver-podman
    mkdir -p ~/.local/libexec/openshell
    cp target/release/openshell-driver-podman ~/.local/libexec/openshell/.
    ```

- OpenShell Runtime
    ```toml
    [openshell]
    version=2

    [openshell.gateway]
    driver_dir="/Users/will/.local/libexec/openshell"

    [openshell.gateway.auth]
    allow_unauthenticated_users = true

    [openshell.drivers.podman]
    sandbox_runtime_path = "/Users/will/.local/share/openshell/runtime/openshell-supervisor"

    ```

    ```sh
    /opt/homebrew/opt/openshell/bin/openshell-gateway --disable-tls
    ```

- Local Debugging
    ```sh
    openshell gateway remove openshell
    openshell gateway add http://127.0.0.1:17670 --local
    openshell gateway list
    openshell status
    ```


- Profile
    ```sh
    openshell profile lint -f provider.yaml
    openshell profile import -f provider.yaml
    # export key AIGW_API_KEY=blah
    openshell provider create --name aigw --type aigw --from-existing
    ```


- Local TLS
    ```sh
    mkdir -p ~/.local/state/openshell/tls
    openssl req -x509 -newkey rsa:2048 -nodes \
    -keyout ~/.local/state/openshell/tls/key.pem \
    -out ~/.local/state/openshell/tls/cert.pem \
    -days 365 -subj "/CN=localhost" \
    -addext "subjectAltName=DNS:localhost,IP:127.0.0.1"

    cp ~/.local/state/openshell/tls/cert.pem ~/.local/state/openshell/tls/ca.pem

    ```
    
    Edit `gateway.toml` to add the `ca.pem` under `[openshell.gateway]`

    ```sh
    openshell-gateway \
    --tls-cert ~/.local/state/openshell/tls/cert.pem \
    --tls-key ~/.local/state/openshell/tls/key.pem
    ```

- Local Homebrew
    ```sh
    openshell-gateway \
    --tls-cert ~/.local/state/openshell/homebrew/tls/server/tls.crt \ 
    --tls-key ~/.local/state/openshell/homebrew/tls/server/tls.key 
    ```