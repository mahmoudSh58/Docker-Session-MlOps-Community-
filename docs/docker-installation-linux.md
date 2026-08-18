# Docker Engine on Ubuntu

These commands use Docker's official apt repository. They are intended for Ubuntu 22.04 (Jammy), 24.04 (Noble), and newer supported releases.

## 1. Update the system and install dependencies

```bash
sudo apt update
sudo apt install -y ca-certificates curl
```

## 2. Add Docker's official repository

```bash
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo \"$VERSION_CODENAME\") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
```

## 3. Install Docker Engine

```bash
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

## 4. Start and enable the service

```bash
sudo systemctl enable --now docker
sudo systemctl status docker --no-pager
```

## 5. Verify the installation

```bash
docker --version
docker compose version
sudo docker run hello-world
```

## Run Docker without `sudo`

The Docker socket grants root-equivalent access. Only do this on a trusted, single-user development machine.

```bash
sudo usermod -aG docker "$USER"
newgrp docker
docker run hello-world
```

If the group change does not take effect, log out and back in. Never expose the Docker socket to untrusted users.

## Troubleshooting

```bash
systemctl is-active docker
journalctl -u docker --no-pager -n 50
```

See the [Docker Engine installation documentation](https://docs.docker.com/engine/install/ubuntu/) for supported versions and uninstall instructions.
