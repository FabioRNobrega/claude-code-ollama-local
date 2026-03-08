# Claude Code + Ollama + .NET 10 Minimal API

A fully Dockerized dev environment — no local installs required.

## Services

| Service | Description | Port |
|---------|-------------|------|
| `ollama` | Local LLM server running qwen2.5-coder:3b | 11434 |
| `claude` | Claude Code CLI wired to Ollama | — |
| `api` | .NET 10 Minimal API with Swagger | 8080 |

## Getting Started

```bash
# Start everything
docker compose up --build

# API is available at:
# http://localhost:8080/swagger   ← Swagger UI
# http://localhost:8080/health    ← Health check
# http://localhost:8080/hello     ← Demo endpoint
```

## Using Claude Code

```bash
# Shell into the claude container
docker compose exec claude bash

# Run Claude Code (uses Ollama as backend)
claude
```

## Project Structure

```
.
├── docker-compose.yml   # All services
├── Dockerfile           # Claude Code container
├── api/
│   ├── Api.csproj       # .NET 10 project
│   ├── Program.cs       # Minimal API entrypoint
│   ├── appsettings.json
│   └── Dockerfile       # API container (with hot reload)
└── README.md
```

## Hot Reload

The `api/` folder is mounted into the container, so `dotnet watch` will
pick up changes automatically — edit files locally, see changes live.
