# Docker Learning Repository

[![Docker](https://img.shields.io/badge/Docker-current-2496ED?logo=docker&logoColor=white)](https://docs.docker.com/)
[![Compose](https://img.shields.io/badge/Compose-v2-2496ED?logo=docker&logoColor=white)](https://docs.docker.com/compose/)

A practical, step-by-step Docker course for beginners moving toward intermediate workflows. Every lesson is self-contained, runnable locally, and includes expected output, troubleshooting, and cleanup commands.

## Table Of Contents

- [Roadmap](#roadmap)
- [Prerequisites](#prerequisites)
- [Quick start](#quick-start)
- [Architecture](#architecture)
- [Repository conventions](#repository-conventions)

## Roadmap

1. [Install Docker](01-install-docker/README.md)
2. [Docker Images and Containers](02-images-and-containers/README.md)
3. [Docker Networking](03-docker-networking/README.md)
4. [Docker Storage and Volumes](04-storage-and-volumes/README.md)
5. [Writing a Dockerfile](05-writing-dockerfile/README.md)
6. [Docker Compose](06-docker-compose/README.md)
7. [Docker Security with Trivy](07-docker-security-trivy/README.md)

## Prerequisites

- A supported Linux distribution or Windows 10/11 with Docker Desktop.
- A terminal and a browser.
- Basic command-line familiarity.
- Optional for lesson 7: Trivy.

Start with the [Linux installation guide](docs/docker-installation-linux.md), [Windows installation guide](docs/docker-installation-windows.md), and [Compose installation guide](docs/docker-compose-installation.md).

## Quick Start

Verify Docker:

```bash
docker --version
docker compose version
docker run --rm hello-world
```

Run the Flask lesson:

```bash
cd 05-writing-dockerfile
docker build -t my-app:latest .
docker run -d --name my-app -p 5000:5000 my-app:latest
curl http://localhost:5000
```

Open <http://localhost:5000>, then clean up:

```bash
docker rm -f my-app
docker image rm my-app:latest
```

Run the multi-container lesson:

```bash
cd 06-docker-compose
docker compose up -d --build
docker compose ps
curl http://localhost:5000
```

Open <http://localhost:5000> and tear it down with `docker compose down -v`.

## Architecture

The diagram shows how the CLI reaches the engine locally through `/var/run/docker.sock`, how a remote client can connect over TCP port `2375`, and how Docker Engine delegates container execution through containerd and runc.

![Docker architecture diagram: CLI, Docker Engine, containerd, runc, images, containers, and registry](docs/Docker%20architecture.png)

The source diagram is available at [`docs/Docker architecture.png`](docs/Docker%20architecture.png), so it is rendered automatically when this repository is viewed on GitHub.

See the [architecture notes](docs/docker-architecture.md) for security context around the Docker socket and unencrypted TCP port.

## Repository Conventions

- Examples use `docker compose`, the modern Compose v2 command.
- Host ports are chosen for local learning and can be changed if already occupied.
- Cleanup commands remove containers, images, networks, and volumes created by each lesson.
- Never expose an unauthenticated Docker TCP socket on a network. Use TLS and access controls for remote administration.

## Suggested Extensions

- Add health checks and a non-root user to the Flask images.
- Publish a local image to a private registry.
- Add a CI job that builds, runs tests, and executes a Trivy severity gate.
- Compare a bind mount with a named volume during live code editing.
