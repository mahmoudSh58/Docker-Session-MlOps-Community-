# Docker Desktop on Windows

## Requirements

- Windows 10 22H2 (build 19045) or Windows 11 22H2 or newer, 64-bit.
- Hardware virtualization enabled in firmware.
- At least 4 GB RAM; 8 GB or more is more comfortable.
- Administrator rights for installation.

Docker Desktop uses the WSL 2 based engine by default. Windows Home can use Linux containers through WSL 2.

## 1. Install or update WSL 2

Open PowerShell as Administrator:

```powershell
wsl --install
wsl --update
wsl --set-default-version 2
```

Restart Windows if prompted, then confirm:

```powershell
wsl --status
wsl --list --verbose
```

## 2. Install Docker Desktop

1. Download Docker Desktop from [docker.com/products/docker-desktop](https://www.docker.com/products/docker-desktop/).
2. Run the installer and keep **Use WSL 2 instead of Hyper-V** selected when offered.
3. Start Docker Desktop and accept the terms.
4. In **Settings > General**, enable **Use the WSL 2 based engine**.
5. In **Settings > Resources > WSL Integration**, enable the Linux distribution you use.

## 3. Verify Docker

Open PowerShell or your WSL terminal:

```powershell
docker --version
docker compose version
docker run hello-world
```

## Common problems

- **Virtualization disabled:** enable Intel VT-x or AMD-V in UEFI/BIOS, then reboot.
- **WSL 2 unavailable:** install current Windows updates and rerun `wsl --update` from an elevated PowerShell.
- **Daemon not running:** launch Docker Desktop and wait for the whale icon to report it is running.

See the [official Windows install guide](https://docs.docker.com/desktop/setup/install/windows-install/).
