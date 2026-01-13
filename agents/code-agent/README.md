# Code Agent

Generates code implementation for user stories using Auggie CLI.

## Description

This agent:
1. Fetches user story details from Jira
2. Creates a feature branch
3. Generates code implementation using Auggie CLI
4. Commits changes
5. Creates a pull request

## Usage

```bash
./agent.sh \
  --jira-ticket-id PROJ-123 \
  --epic-id PROJ-100 \
  --workspace-root /path/to/workspace \
  --base-branch main
```

## Parameters

| Parameter | Required | Default | Description |
|-----------|----------|---------|-------------|
| `--jira-ticket-id` | Yes | - | Jira ticket ID |
| `--epic-id` | Yes | - | Epic ID |
| `--workspace-root` | Yes | - | Workspace root directory |
| `--base-branch` | No | `main` | Base branch name |

## Outputs

- Feature branch created
- Code implementation committed
- Pull request created
- Output JSON with PR details

## Environment Variables

```bash
AUGGIE_API_KEY=your_api_key_here
JIRA_API_TOKEN=your_jira_token_here
JIRA_BASE_URL=https://your-domain.atlassian.net
JIRA_EMAIL=your-email@example.com
GITHUB_TOKEN=your_github_token_here
```

## Dependencies

- Auggie CLI
- Git
- GitHub CLI (gh)
- jq
- curl

## Version History

- **1.0.0** (2026-01-13) - Initial release
