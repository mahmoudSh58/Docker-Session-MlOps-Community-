# 02. Images and Containers

An image is an immutable, layered package containing filesystem content and metadata. A container is a runnable instance of an image with an isolated process, network, and writable layer.

## Learning objectives

- Pull, inspect, run, stop, remove, and execute commands in containers.
- Distinguish images from containers and foreground from detached mode.

## Prerequisites

- Docker installed and running.
- A browser and a terminal.

## Project structure

```text
02-images-and-containers/
└── README.md
```

## Walkthrough

```bash
docker pull nginx:stable-alpine
docker images nginx
docker run --name my-nginx -p 8080:80 nginx:stable-alpine
```

The last command occupies the terminal. Press `Ctrl+C`, then run detached mode:

```bash
docker rm my-nginx
docker run -d --name my-nginx -p 8080:80 nginx:stable-alpine
docker ps
docker ps -a
```

Open <http://localhost:8080>. The host port `8080` forwards to Nginx's container port `80`.

Execute a command inside the running container:

```bash
docker exec -it my-nginx sh
nginx -v
exit
```

Manage its lifecycle:

```bash
docker stop my-nginx
docker start my-nginx
docker logs my-nginx
docker stop my-nginx
docker rm my-nginx
docker image rm nginx:stable-alpine
```

## Expected result

The browser shows the Nginx welcome page. `docker ps` shows `my-nginx` while it is running; after `docker rm`, it is gone but the image can be removed separately.

## Common problems

- **Port already allocated:** choose another host port, for example `-p 8081:80`.
- **Name already in use:** remove the old container with `docker rm -f my-nginx`.
- **No browser response:** check `docker ps` and `docker logs my-nginx`.

## Cleanup

```bash
docker rm -f my-nginx 2>/dev/null || true
docker image rm nginx:stable-alpine 2>/dev/null || true
```

## Summary

Images are reusable templates; containers are disposable runtime instances. Keep images, not containers, as the unit you build and share.

## Next topic

Continue with [03. Docker Networking](../03-docker-networking/README.md).
