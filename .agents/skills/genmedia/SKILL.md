---
name: genmedia
description: Use the genmedia CLI to work with fal.ai media generation from Codex. Use this skill when the user wants to install or verify genmedia, search fal.ai models, inspect model schemas, run image/video/audio generations, submit async jobs, check job status, upload inputs to fal.ai CDN, download generated media, compare fal.ai models, or operate fal.ai from shell/JSON workflows instead of writing app code.
---

# Genmedia

Use `genmedia` as a terminal-first fal.ai operator for discovery, schema inspection, one-off generation, batch experimentation, and project-local media assets. Prefer direct fal.ai SDK/API integration when the user is building production app code.

## Decision Rule

- Use `genmedia` for Codex-operated tasks: find models, inspect inputs, run jobs, download outputs, compare results, and create local assets.
- Use fal.ai SDKs or REST directly for application features: backend workers, web apps, typed code, browser-safe auth proxies, webhooks, streaming, realtime sessions, or deploy/runtime work.

## Install And Verify

First check whether the CLI exists:

```bash
command -v genmedia
genmedia version
```

If missing and the user wants to use or install it, install from the official script:

```bash
curl https://genmedia.sh/install -fsS | bash
```

The installer downloads a platform binary from `fal-ai-community/genmedia-cli` releases into `~/.genmedia/bin`, verifies checksums when available, and may add `~/.genmedia/bin` or `~/.local/bin` to PATH.

If PATH is not updated in the current shell, use:

```bash
export PATH="$HOME/.genmedia/bin:$HOME/.local/bin:$PATH"
```

## Setup

Prefer project or shell environment auth unless the user wants the CLI to persist the key:

```bash
export FAL_KEY="..."
genmedia setup --non-interactive --output-format json --auto-load-env --no-auto-update
```

For persistent local config, use:

```bash
genmedia setup
```

Set `GENMEDIA_NO_ANALYTICS=1` when the user wants to avoid released-binary analytics. Set `GENMEDIA_NO_UPDATE=1` when the user wants no background update checks.

## Agent Defaults

- Prefer structured output: pass `--json` when available, or pipe output through `cat` if the command documents JSON-on-pipe behavior.
- Save generated media into an explicit project folder such as `outputs/genmedia/` or a user-provided path.
- Inspect a model schema before running unfamiliar endpoints.
- Use async mode for slow video jobs, then check status and download results.
- Never echo API keys or write them into tracked files.

## Core Commands

Search models:

```bash
genmedia models "text to video" --json
genmedia models "flux" --category text-to-image --limit 10 --json
genmedia models --endpoint_id fal-ai/flux/dev --expand openapi-3.0 --json
```

Inspect schema:

```bash
genmedia schema fal-ai/flux/dev --json
genmedia schema fal-ai/flux/dev --format openapi --json
genmedia run fal-ai/flux/dev --help
```

Run and download:

```bash
mkdir -p outputs/genmedia
genmedia run fal-ai/flux/dev \
  --prompt "a cinematic still of a cat on the moon" \
  --download "outputs/genmedia/{request_id}-{index}.{ext}" \
  --json
```

Submit async video work:

```bash
genmedia run fal-ai/veo3.1 \
  --prompt "a dog running through a sunlit field" \
  --async \
  --json
```

Check async status and fetch results:

```bash
genmedia status fal-ai/veo3.1 <request_id> --json
genmedia status fal-ai/veo3.1 <request_id> \
  --result \
  --download "outputs/genmedia/{request_id}-{index}.{ext}" \
  --json
```

Upload local inputs:

```bash
genmedia upload ./input.png --json
```

Check pricing or docs:

```bash
genmedia pricing fal-ai/flux/dev --json
genmedia docs "image to video model input reference" --json
```

## Output Handling

When using `--download`, look for `downloaded_files` in JSON output and report the local paths to the user. If multiple models are compared, put each model in a separate subfolder or filename prefix so outputs remain traceable.

For failed jobs, capture the command, endpoint ID, non-secret inputs, request ID if present, and error output. Then inspect `genmedia schema <endpoint_id>` before retrying with changed parameters.
