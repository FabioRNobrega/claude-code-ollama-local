# Claude Code + Ollama + .NET 10 Minimal API

A fully Dockerized dev environment — no local installs required.

## Services

| Service | Description | Port |
|---------|-------------|------|
| `ollama` | Local LLM server running qwen2.5-coder:7b | 11434 |
| `claude` | Claude Code CLI wired to Ollama | — |
| `api` | .NET 10 Minimal API with Swagger | 8080 |

## Getting Started

```bash
make docker-build
```

them

```bash
make docker-run
```

To watch the ollama download the LLM see `make ollama-logs`

## Using Claude Code

```bash
make claude-run
```

## Project Structure

```bash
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
