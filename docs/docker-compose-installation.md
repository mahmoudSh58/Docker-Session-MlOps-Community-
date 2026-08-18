# Docker Compose Installation

Modern Docker Desktop includes Compose. Docker Engine on Linux receives Compose as the `docker-compose-plugin` package.

## Linux

If Docker was installed using this repository's Ubuntu guide, Compose is already installed. Otherwise:

```bash
sudo apt update
sudo apt install -y docker-compose-plugin
docker compose version
```

## Windows

Docker Desktop includes Compose. Install or update Docker Desktop, start it, and verify from PowerShell:

```powershell
```

## Compose v2 versus the legacy command

Use the integrated v2 command with a space:

```bash
```

The older `docker-compose` command with a hyphen was a separate Python-based tool. It is legacy and is not required for this repository. Compose v2 reads `compose.yaml` and supports the current Docker CLI integration.
