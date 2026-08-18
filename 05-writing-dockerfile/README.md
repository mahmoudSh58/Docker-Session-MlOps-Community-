# 05. Writing a Dockerfile

This lesson packages a small Flask web application into a reproducible image.

## Learning objectives

- Write a Dockerfile using `FROM`, `WORKDIR`, `COPY`, `RUN`, `EXPOSE`, and `CMD`.
- Build an image and run it with a published port.
- Inspect output with container logs.

## Prerequisites

- Docker installed and running.
- No local Python installation is required.

## Project structure

```text
05-writing-dockerfile/
├── README.md
├── Dockerfile
├── .dockerignore
├── app.py
└── requirements.txt
```

## Build and run

```bash
docker build --tag my-app:latest .
docker run --detach --publish 5000:5000 --name my-app my-app:latest
```

Open <http://localhost:5000> or run `curl http://localhost:5000`.

## How the Dockerfile works

- `FROM` selects the Python base image.
- `WORKDIR` sets the current directory inside the image.
- `COPY` places dependency and application files in the image.
- `RUN` installs dependencies while building the image.
- `EXPOSE` documents the port the process listens on; it does not publish it.
- `CMD` supplies the default runtime command.

View logs and metadata:

```bash
docker logs my-app
docker inspect my-app --format '{{json .Config.ExposedPorts}}'
```

## Expected result

The endpoint returns JSON containing `Hello from a Dockerized Flask app!`.

## Common problems

- **Port is busy:** use `-p 5001:5000` and open port 5001.
- **Build context error:** run `docker build` from this directory so `Dockerfile` and `app.py` are available.
- **Container exits:** use `docker ps -a` and `docker logs my-app`.

## Cleanup

```bash
docker rm --force my-app
docker image rm my-app:latest
```

## Summary

A Dockerfile turns source code and dependencies into a portable image. Keep build inputs small with `.dockerignore` and pin direct dependencies for repeatable builds.

## Next topic

Continue with [06. Docker Compose](../06-docker-compose/README.md).
