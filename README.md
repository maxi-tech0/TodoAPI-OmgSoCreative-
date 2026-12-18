# TodoAPI

> **Currently not deployed. Im setting up a home server.**

Pet project for practicing ASP.NET development. Started as a simple CRUD API and
evolved with authentication, testing, Docker and CI/CD.

## Stack
- **Backend:** C#, .NET 10, ASP.NET Core Web API, EF Core 9
- **DB:** PostgreSQL, Redis (Redis Stack)
- **Auth:** JWT (access + refresh), BCrypt
- **Testing:** xUnit, Moq
- **Logging:** Serilog
- **Validation:** FluentValidation
- **Infrastructure:** Docker / Docker Compose
- **CI/CD:** GitHub Actions, images published to GHCR
- **Docs:** Swagger UI

## How to run

```bash
git clone https://github.com/maxi-tech0/TodoAPI-OmgSoCreative-.git
cd TodoAPI-OmgSoCreative-/backend
```

### Option 1: everything in Docker

**Dev** (builds the image locally, uses `.env.dev`):
```bash
bash dev-exec.sh
```
- Swagger: http://localhost:8080/swagger
- Redis Insight: http://localhost:8001

**Prod** (pulls the published image, needs a real `.env` that is not in the repo):
```bash
bash prod-exec.sh
```
The API is not exposed outside the Docker network and has no Swagger.
Frontend and reverse proxy will be described here when ready.

Database migrations run automatically in a separate `migration` container
before the API starts.

### Option 2: API locally, DB and Redis in Docker
```bash
docker compose -f docker-compose-dev.yml --env-file .env.dev up -d db cache
cd TodoAPI.WebAPI
dotnet watch run
```

## API endpoints

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| POST | `/User/register` | No | Register a new user |
| POST | `/User/login` | No | Log in and receive tokens |
| POST | `/User/refresh` | No | Refresh the access token |
| POST | `/User/logout` | Yes | Log out
| GET | `/Task` | Yes | Get all tasks |
| POST | `/Task` | Yes | Create a new task |
| PATCH | `/Task/{id}` | Yes | Update a task |
| DELETE | `/Task/{id}` | Yes | Delete a task |
