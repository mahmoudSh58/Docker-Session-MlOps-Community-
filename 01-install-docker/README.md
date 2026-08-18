# 01. Install Docker

This topic gets Docker installed and proves the installation works before the hands-on lessons begin.

## Learning objectives

- Install Docker Engine on Ubuntu or Docker Desktop on Windows.
- Understand the WSL 2 backend used by Docker Desktop.
- Verify the CLI and run the official `hello-world` image.

## Prerequisites

- An Ubuntu 22.04+ machine or Windows 10/11 with administrator access.
- Internet access.
- A terminal: Bash on Linux, or PowerShell on Windows.

## Project structure

```text
01-install-docker/
└── README.md
```

## Step-by-step

Read the platform-specific guide before installing:

- [Install Docker Engine on Ubuntu](../docs/docker-installation-linux.md)
- [Install Docker Desktop on Windows](../docs/docker-installation-windows.md)
- [Install and verify Compose](../docs/docker-compose-installation.md)

Run these verification commands after installation:

```bash
docker --version
docker compose version
docker run hello-world
```

`hello-world` downloads a small image, starts a container, prints a success message, and exits.

## Expected result

The version commands print installed versions. `docker run hello-world` ends with `Hello from Docker!`.

## Common problems

- **Permission denied on Linux:** log out and in after adding your user to the `docker` group, or use `sudo` temporarily.
- **Docker daemon is unavailable:** start Docker Engine on Linux or launch Docker Desktop on Windows.
- **WSL integration errors:** run `wsl --update`, restart Docker Desktop, and enable your distro under Settings > Resources > WSL Integration.

## Cleanup

```bash
docker image rm hello-world
```

## Summary

Docker is ready when the CLI can reach the engine and the test container completes successfully.

## Next topic

Continue with [02. Images and Containers](../02-images-and-containers/README.md).
