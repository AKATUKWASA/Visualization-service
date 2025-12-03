## Visualization Project

This project bundles three independent services that together form a
visualization platform:

- `backend/` — Python analytics backend microservice built on top of
  the PyPI `apache-superset` package.
- `web/` — React + TypeScript + Vite web frontend that talks to the backend.
- `mobile/` — Flutter client (mobile-first, with an optional web build) that
  reuses the same backend APIs.

Each service is intended to live in its own repository eventually; here they
are colocated for convenience and local orchestration.

### Running everything with Docker Compose (conceptual)

```bash
cd Visualization
docker compose up --build
```

This will:

- Build and run the `backend` on `http://localhost:8088`
- Build and run the `web` UI on `http://localhost:3000`
- Build and run the Flutter Web build (optional) on `http://localhost:3001`

Adjust the compose file and Dockerfiles as needed for your environment.


