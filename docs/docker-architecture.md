# Docker Architecture Notes

The accompanying PNG, [`Docker architecture.png`](Docker%20architecture.png), is a visual reference for the main Docker components and is embedded in the root README.

- The Docker CLI sends commands to Docker Engine through the local Unix socket `/var/run/docker.sock` on Linux.
- A remote Docker client can use the Engine API over TCP. Port `2375` is conventionally unencrypted and must never be exposed publicly; use TLS on port `2376` or a protected SSH tunnel instead.
- Docker Engine manages images, networks, volumes, and containers.
- `containerd` manages container lifecycle operations and calls `runc`, the OCI runtime that creates the isolated process.
- Docker Hub or another registry stores and distributes images. `docker pull` downloads layers and `docker push` uploads them.
