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

Ad-hoc one-shot prompts also work:

```bash
docker compose run --rm vibe -p "Summarize this repo"
```

Notes:

- The API key is passed at runtime via `.env` and is never baked into the image.
- `~/.vibe` (credentials, config, sessions) persists in the `vibe-data` volume; `./workspace` is bind-mounted into the container as `/workspace`.
- To upgrade Vibe, change `VIBE_VERSION` in the `Dockerfile` and rebuild.
- For git commits made inside the container, set an identity via environment, e.g. add to `.env`:
  `GIT_AUTHOR_NAME`, `GIT_AUTHOR_EMAIL`, `GIT_COMMITTER_NAME`, `GIT_COMMITTER_EMAIL`.
