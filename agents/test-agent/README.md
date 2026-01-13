# Test Agent

Generates unit tests for code implementations using Auggie CLI.

## Description

This agent generates comprehensive unit tests for code changes in a user story.

## Usage

```bash
./agent.sh \
  --jira-ticket-id PROJ-123 \
  --workspace-root /path/to/workspace \
  --branch-name feature/PROJ-123
```

## Parameters

| Parameter | Required | Default | Description |
|-----------|----------|---------|-------------|
| `--jira-ticket-id` | Yes | - | Jira ticket ID |
| `--workspace-root` | Yes | - | Workspace root directory |
| `--branch-name` | No | - | Branch name |

## Outputs

- Test files generated
- Output JSON with test details

## Environment Variables

```bash
AUGGIE_API_KEY=your_api_key_here
JIRA_API_TOKEN=your_jira_token_here
JIRA_BASE_URL=https://your-domain.atlassian.net
JIRA_EMAIL=your-email@example.com
```

## Dependencies

- Auggie CLI
- Git
- jq

## Version History

- **1.0.0** (2026-01-13) - Initial release
