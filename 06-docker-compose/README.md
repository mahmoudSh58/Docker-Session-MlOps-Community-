# 06. Docker Compose

Compose describes and runs the Flask application and Redis database as one small application stack.

## Learning objectives

- Define services, environment variables, networks, volumes, ports, and dependencies.
- Start, inspect, log, and stop a multi-container application with one command.

## Prerequisites

- Docker Desktop or Docker Engine plus the Compose plugin.
- Verify with `docker compose version`.

## Project structure

```text
06-docker-compose/
├── README.md
├── compose.yaml
├── Dockerfile
├── .dockerignore
├── app.py
└── requirements.txt
```

## Run the stack

```bash
docker compose config
docker compose up --detach --build
docker compose ps
docker compose logs --follow app
```

Open <http://localhost:5000> several times. The `visits` value increases because Redis stores the counter.

## Compose file tour

- `services` defines the `app` and `redis` containers.
- `build` builds the app from the local Dockerfile.
- `environment` tells the app the Redis service hostname.
- `ports` publishes the app to the host.
- `depends_on` starts Redis before the app container; application-level readiness should still be handled by production apps.
- `networks` gives both services private DNS and connectivity.
- `volumes` keeps Redis data when containers are recreated.

## Expected result

`docker compose ps` shows two running services and each request returns JSON with an increasing `visits` count.

## Common problems

- **Port 5000 is busy:** change the left side of `"5000:5000"`.
- **Stale build:** use `docker compose up -d --build`.
- **App cannot connect to Redis:** inspect `docker compose logs redis`; the hostname is `redis`, not `localhost`.

## Cleanup

```bash
docker compose down
docker compose down --volumes  # Also delete the Redis named volume and its data.
```

## Summary

Compose makes a repeatable local environment explicit, reviewable, and easy to start or tear down.

## Next topic

Continue with [07. Docker Security with Trivy](../07-docker-security-trivy/README.md).
