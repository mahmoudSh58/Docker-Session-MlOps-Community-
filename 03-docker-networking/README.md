# 03. Docker Networking

Containers need networks to communicate with one another and with the outside world. Docker provides bridge, host, and none network drivers.

## Learning objectives

- Create a user-defined bridge network.
- Use container names as DNS names.
- Understand bridge, host, and none at a practical level.

## Prerequisites

- Docker installed and running.
- `curl` available in the terminal, or a browser for the app endpoint.

## Project structure

```text
03-docker-networking/
├── README.md
├── app/
│   └── server.py
└── Dockerfile
```

## Network types

- **Bridge:** the normal isolated network; user-defined bridges provide automatic DNS by container name.
- **Host:** the container shares the host network namespace; it is less isolated and behaves differently across platforms.
- **None:** no network interfaces beyond loopback.

## Build and run

```bash
docker build -t docker-network-demo:latest .
docker network create app-network
docker network ls
docker run -d --name database --network app-network redis:7-alpine
docker run -d --name application --network app-network -p 8081:8080 docker-network-demo:latest
```

The application resolves `database` through Docker's embedded DNS and checks that Redis accepts TCP connections.

```bash
curl http://localhost:8081
docker exec application getent hosts database
docker network inspect app-network
```

## Expected result

The response reports `Redis is reachable at database:6379`. The network inspection lists both containers.

## Common problems

- **Could not resolve database:** both containers must be attached to the same user-defined network.
- **Connection refused:** wait a few seconds for Redis to start, then retry.
- **Port collision:** change `-p 8081:8080` to another host port.

## Cleanup

```bash
docker rm -f application database
docker image rm docker-network-demo:latest
docker image rm redis:7-alpine
docker network rm app-network
```

## Summary

Put related containers on a named bridge network and call services by their container or Compose service name, not by an IP address.

## Next topic

Continue with [04. Storage and Volumes](../04-storage-and-volumes/README.md).
