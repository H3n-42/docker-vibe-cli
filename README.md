# docker-vibe-cli

Custom Docker image bundling the [Mistral Vibe CLI](https://github.com/mistralai/mistral-vibe) (pinned version) plus a typical terminal toolset for development work (git, jq, yq, csvkit, pandoc, ripgrep, fd, bat, delta, vim/nano, tmux, ...).

## Setup

1. Copy `.env.example` to `.env` and fill in your key:

   ```bash
   cp .env.example .env
   # edit .env: MISTRAL_API_KEY=...
   ```

2. Build the image:

   ```bash
   docker compose build
   ```

## Usage

Put the project you want to work on into `./workspace/`, then start an interactive session:

```bash
docker compose run --rm vibe
```

On first launch, if neither `MISTRAL_API_KEY` nor `~/.vibe/.env` exists, the entrypoint runs `vibe --setup` (interactive sign-in / API key prompt) before starting the session. Credentials are stored in the persisted `vibe-data` volume, so setup only runs once. You can also trigger it manually anytime with `docker compose run --rm vibe --setup`.

Ad-hoc one-shot prompts also work:

```bash
docker compose run --rm vibe -p "Summarize this repo"
```

Notes:

- The API key is passed at runtime via `.env` and is never baked into the image.
- The default `~/.vibe/config.toml` sets `default_agent = "auto-approve"`, so vibe runs all tool calls (file edits, shell commands, ...) without approval prompts. This is only safe because the CLI runs inside the container — but note that `./workspace` is bind-mounted, so changes vibe makes there land on the host. Remove that line from the config if you want per-call approval back.
- `~/.vibe` (credentials, config, sessions) persists in the `vibe-data` volume; `./workspace` is bind-mounted into the container as `/workspace`.
- To upgrade Vibe, change `VIBE_VERSION` in the `Dockerfile` and rebuild.
- Git identity and settings are loaded from the host: `~/.gitconfig` is bind-mounted read-only into the container. If the host file does not exist, create it first (`git config --global user.name ...` / `user.email ...`); otherwise Docker will create a directory in its place.
