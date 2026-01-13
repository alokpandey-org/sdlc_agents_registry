# Epic Agent

Generates epic and user stories from Business Requirements Document (BRD) using Auggie CLI.

## Description

This agent takes a BRD markdown file as input and generates:
- A Jira Epic with comprehensive details
- Multiple User Stories linked to the epic
- JSON artifacts for downstream processing

## Usage

### Command Line

```bash
./agent.sh \
  --brd-path requirements/brd.md \
  --workspace-root /path/to/workspace \
  --output-dir sdlc-artifacts \
  --context-dirs "src,docs"
```

### Parameters

| Parameter | Required | Default | Description |
|-----------|----------|---------|-------------|
| `--brd-path` | Yes | - | Path to BRD markdown file |
| `--workspace-root` | Yes | - | Root directory of the workspace |
| `--output-dir` | No | `sdlc-artifacts` | Output directory for artifacts |
| `--context-dirs` | No | - | Comma-separated context directories |
| `--non-interactive` | No | - | Run in non-interactive mode |

## Outputs

The agent generates the following files:

- `{output-dir}/epic-stories/epic.json` - Epic details
- `{output-dir}/epic-stories/stories.json` - Array of user stories
- `{output-dir}/epic-stories/epic-{id}.md` - Epic markdown
- `{output-dir}/epic-stories/story-{id}.md` - Story markdown files

## Environment Variables

Create a `.env` file with the following variables:

```bash
AUGGIE_API_KEY=your_api_key_here
JIRA_API_TOKEN=your_jira_token_here
JIRA_BASE_URL=https://your-domain.atlassian.net
JIRA_EMAIL=your-email@example.com
JIRA_PROJECT_KEY=PROJ
```

See `.env.example` for a template.

## Dependencies

- **Auggie CLI** - AI-powered code generation
- **jq** - JSON processing
- **curl** - HTTP requests
- **bash** - Shell scripting

## Exit Codes

- `0` - Success
- `1` - General error
- `2` - Missing required parameters
- `3` - BRD file not found
- `4` - Auggie CLI error

## Examples

### Basic Usage

```bash
./agent.sh \
  --brd-path requirements/feature-x.md \
  --workspace-root /Users/dev/project
```

### With Context Directories

```bash
./agent.sh \
  --brd-path requirements/feature-x.md \
  --workspace-root /Users/dev/project \
  --context-dirs "src/api,src/models,docs"
```

### Non-Interactive Mode

```bash
./agent.sh \
  --brd-path requirements/feature-x.md \
  --workspace-root /Users/dev/project \
  --non-interactive
```

## Version History

- **1.0.0** (2026-01-13) - Initial release
