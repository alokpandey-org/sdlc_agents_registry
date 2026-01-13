# Agentic SDLC Agents Registry

Central repository for all SDLC automation agents used in the agentic workflow system.

## Overview

This registry contains all agents that can be used in SDLC workflows, including:
- Epic and user story generation
- Code implementation
- Test generation
- Code review

## Available Agents

### 1. Epic Agent
**ID:** `epic-agent`  
**Description:** Generates epic and user stories from Business Requirements Document (BRD)  
**Version:** 1.0.0

### 2. Code Agent
**ID:** `code-agent`  
**Description:** Generates code implementation for user stories  
**Version:** 1.0.0

### 3. Test Agent
**ID:** `test-agent`  
**Description:** Generates tests for code implementations  
**Version:** 1.0.0

### 4. Review Agent
**ID:** `review-agent`  
**Description:** Reviews code and provides feedback  
**Version:** 1.0.0

## Repository Structure

```
agentic-sdlc-agents/
├── README.md
├── registry.json                    # agent metadata
├── agents/
│   ├── epic-agent/
│   │   ├── agent.sh                 # main script
│   │   ├── config.json              # agent configuration
│   │   ├── .env.example             # environment variables
│   │   └── README.md                # documentation
│   ├── code-agent/
│   ├── test-agent/
│   └── review-agent/
└── scripts/
    ├── install-dependencies.sh      # install all dependencies
    └── validate-agents.sh           # validate all agents
```

## Usage

### For Workers

```bash
# clone the registry
git clone https://github.com/alokpandey-org/agentic-sdlc-agents.git

# set environment variable
export AGENT_REGISTRY_PATH=./agentic-sdlc-agents

# workers will automatically load agents from this path
```

### For Developers

See individual agent directories for detailed documentation on each agent.

## Adding New Agents

1. Create a new directory under `agents/`
2. Add `agent.sh`, `config.json`, and `README.md`
3. Update `registry.json` with agent metadata
4. Submit a pull request

## License

MIT
