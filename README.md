# X Rails

Rails frontend layer that consumes the NestJS API for data and business logic.

## Environment

Copy the example file first:

```bash
cp .env.example .env
```

Main variables:

```env
RAILS_ENV=development
PORT=3000
APP_PORT=3002
NEST_API_URL=http://host.docker.internal:3001
RAILS_MAX_THREADS=5
```

If Rails runs outside Docker, change `NEST_API_URL` to `http://localhost:3001`.

## Development With Docker

```bash
docker compose up --build
```

Rails will be available at `http://localhost:3002`.

## Live Reload

- The project directory is bind-mounted into the container.
- Rails reloads code changes in development.
- `LISTEN_GEM_FORCE_POLLING=true` is enabled for reliable file watching in Docker.

## Service Layer

Use service objects under `app/services/nest_api` to talk to NestJS:

- `NestApi::Client`
- `NestApi::HealthService`
- `NestApi::AuthService`
- `NestApi::TweetsService`

This keeps Rails focused on presentation and orchestration while NestJS owns data and logic.
