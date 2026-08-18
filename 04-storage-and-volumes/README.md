# 04. Storage and Volumes

Container files are written to a disposable writable layer by default. Named volumes and bind mounts let data outlive a container.

## Learning objectives

- See why data in a removed container disappears.
- Create, inspect, use, and remove a named volume.
- Compare writable layers, volumes, and bind mounts.

## Prerequisites

- Docker installed and running.

## Project structure

```text
04-storage-and-volumes/
└── README.md
```

## Disposable writable layer

```bash
docker run --name temporary-writer alpine:3.20 sh -c 'echo "lost data" > /data.txt && cat /data.txt'
docker rm temporary-writer
docker run --name temporary-reader alpine:3.20 sh -c 'test ! -f /data.txt && echo "data is gone"'
docker rm temporary-reader
```

Each container gets a writable layer that is removed with the container.

## Named volume example

```bash
docker volume create app-data
docker volume ls
docker volume inspect app-data
docker run --name volume-writer --mount source=app-data,target=/data alpine:3.20 sh -c 'echo "persistent data" > /data/message.txt'
docker rm volume-writer
docker run --name volume-reader --mount source=app-data,target=/data alpine:3.20 cat /data/message.txt
docker rm volume-reader
```

## Storage choices

- **Writable layer:** convenient for temporary files, but coupled to the container lifecycle.
- **Named volume:** managed by Docker and ideal for databases or application data.
- **Bind mount:** maps a host path into a container, useful for source code and local development, for example `-v "$PWD:/app"` in Bash.

## Expected result

The first reader prints `data is gone`; the volume reader prints `persistent data` after the writer has been removed.

## Common problems

- **Volume is empty:** confirm both containers use exactly `-v app-data:/data`.
- **Permission denied:** the container user may not own a bind-mounted host directory.
- **PowerShell path syntax:** use `${PWD}:/app` for a bind mount in PowerShell.

## Cleanup

```bash
docker volume rm app-data
docker image rm alpine:3.20
```

## Summary

Treat containers as replaceable and put state in named volumes or an external data service.

## Next topic

Continue with [05. Writing a Dockerfile](../05-writing-dockerfile/README.md).
