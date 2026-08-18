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
```

The last command occupies the terminal. Press `Ctrl+C`, then run detached mode:

```bash
```

Open <http://localhost:8080>. The host port `8080` forwards to Nginx's container port `80`.

Execute a command inside the running container:

```bash
nginx -v
exit
```

Manage its lifecycle:

```bash
```

## Expected result

The browser shows the Nginx welcome page. `docker ps` shows `my-nginx` while it is running; after `docker rm`, it is gone but the image can be removed separately.

## Common problems

- **Port already allocated:** choose another host port, for example `-p 8081:80`.
- **Name already in use:** remove the old container with `docker rm -f my-nginx`.
- **No browser response:** check `docker ps` and `docker logs my-nginx`.

## Cleanup

```bash
```

## Summary

Images are reusable templates; containers are disposable runtime instances. Keep images, not containers, as the unit you build and share.

## Next topic

Continue with [03. Docker Networking](../03-docker-networking/README.md).
