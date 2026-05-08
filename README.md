# genmedia Codex Skill

A small Codex skill for using [`genmedia`](https://github.com/fal-ai-community/genmedia-cli), the agent-first CLI for fal.ai media generation across 1200+ model endpoints.

This skill teaches Codex when to use `genmedia`, how to install and verify it, how to inspect fal.ai model schemas, and how to run or monitor media generation jobs from the terminal with structured output.

## Why This Exists

`genmedia` is a strong fit for agent-operated workflows:

- search fal.ai models from the terminal
- inspect model inputs before spending credits
- run image, video, and audio generations
- submit async jobs and fetch results later
- download generated assets into a project folder
- compare models without writing Python or TypeScript glue

Use direct fal.ai SDKs or REST APIs when you are building production app code. Use this skill when Codex is operating fal.ai as part of a local creative, research, or asset-generation workflow.

## Quick Start

Clone this repo, then copy the skill into a Codex-scanned skill location.

For a project-local install:

```bash
mkdir -p .agents/skills
cp -R /path/to/genmedia-codex-skill/.agents/skills/genmedia .agents/skills/
```

For a user-local Codex install:

```bash
mkdir -p ~/.codex/skills
cp -R /path/to/genmedia-codex-skill/.agents/skills/genmedia ~/.codex/skills/
```

For a user-local `.agents` install:

```bash
mkdir -p ~/.agents/skills
cp -R /path/to/genmedia-codex-skill/.agents/skills/genmedia ~/.agents/skills/
```

Then ask Codex:

```text
Use $genmedia to find a text-to-video model, inspect its schema, and run a short test generation.
```

Codex can also invoke the skill implicitly when the task is about `genmedia`, fal.ai model discovery, schema inspection, media generation, async job status, uploads, downloads, or terminal/JSON fal.ai workflows.

## Install `genmedia`

The skill does not vendor or install the CLI. When needed, it directs Codex to verify first:

```bash
command -v genmedia
genmedia version
```

If missing:

```bash
curl https://genmedia.sh/install -fsS | bash
```

The installer places the binary under `~/.genmedia/bin` and may add `~/.genmedia/bin` or `~/.local/bin` to PATH.

## Setup

For agent workflows, prefer environment-based auth:

```bash
export FAL_KEY="..."
```

Use interactive setup only when you want `genmedia` to manage local config:

```bash
genmedia setup
```

To configure CLI defaults without the wizard:

```bash
genmedia setup --non-interactive --output-format json --no-auto-load-env --no-auto-update
```

## Example Workflows

Search for a model:

```bash
genmedia models "image to video" --json
```

Inspect model inputs:

```bash
genmedia schema fal-ai/flux/dev --json
genmedia run fal-ai/flux/dev --help
```

Run and download outputs:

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

Fetch async results:

```bash
genmedia status fal-ai/veo3.1 <request_id> \
  --result \
  --download "outputs/genmedia/{request_id}-{index}.{ext}" \
  --json
```

## Repository Layout

```text
.
├── .agents/skills/genmedia/
│   ├── SKILL.md
│   └── agents/openai.yaml
├── scripts/check.sh
├── AGENTS.md
├── LICENSE
└── README.md
```

## Validation

Run:

```bash
./scripts/check.sh
```

The check verifies the required skill files and required frontmatter fields.

## Notes For fal.ai

This is intentionally skill-first. OpenAI’s Codex docs describe skills as reusable workflow authoring units, with plugins as the broader distribution format when a skill should be packaged for other developers to install.

If this proves useful, the natural next step is a plugin wrapper that bundles this skill with marketplace metadata and any future companion skills.

## References

- [`fal-ai-community/genmedia-cli`](https://github.com/fal-ai-community/genmedia-cli)
- [`genmedia` install script](https://genmedia.sh/install)
- [OpenAI Codex skills docs](https://developers.openai.com/codex/skills)
- [OpenAI Codex customization docs](https://developers.openai.com/codex/concepts/customization)
