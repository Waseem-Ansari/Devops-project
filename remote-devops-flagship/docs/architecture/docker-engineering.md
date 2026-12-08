# Docker Engineering

## Build
The Flask application is packaged using a multi-stage Docker build.

## Builder Stage
- Uses Python slim base image.
- Creates a virtual environment.
- Installs application dependencies.

## Runtime Stage
- Uses a clean Python slim base image.
- Copies the virtual environment from the builder.
- Copies application source code.
- Runs as a non-root user.

## Container Configuration
- Application port: 8000
- Host test port: 8080
- Application server: Gunicorn
- Health endpoint: /health
- Container health check enabled.

## Security
- Non-root application user.
- .dockerignore excludes local environment and Git files.
- No credentials are baked into the image.

## Networking
A custom Docker bridge network allows containers to communicate
using container names.

## Storage
A named Docker volume demonstrates data persistence
independently of a container's lifecycle.

## Troubleshooting Commands
- docker ps -a
- docker logs
- docker inspect
- docker stats
- docker top
- docker history

## Day 2 Status
Record build, application test, health check and troubleshooting
results after practical verification.
