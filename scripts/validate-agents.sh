#!/bin/bash
# validate all agents
# this script validates that all agents are properly configured

set -e

echo "Validating agent registry..."

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"

# validate registry.json
echo "Validating registry.json..."
if ! jq empty "$REPO_ROOT/registry.json" 2>/dev/null; then
    echo "Error: registry.json is not valid JSON"
    exit 1
fi
echo "registry.json is valid"

# validate each agent
for agent_dir in "$REPO_ROOT/agents"/*; do
    if [ -d "$agent_dir" ]; then
        agent_name=$(basename "$agent_dir")
        echo ""
        echo "Validating $agent_name..."
        
        # check for agent.sh
        if [ ! -f "$agent_dir/agent.sh" ]; then
            echo "Error: Missing agent.sh in $agent_name"
            exit 1
        fi
        
        # check if executable
        if [ ! -x "$agent_dir/agent.sh" ]; then
            echo "Warning: agent.sh is not executable in $agent_name"
            chmod +x "$agent_dir/agent.sh"
            echo "Made agent.sh executable"
        else
            echo "agent.sh is executable"
        fi
        
        # check for config.json
        if [ ! -f "$agent_dir/config.json" ]; then
            echo "Error: Missing config.json in $agent_name"
            exit 1
        fi
        
        # validate config.json
        if ! jq empty "$agent_dir/config.json" 2>/dev/null; then
            echo "Error: config.json is not valid JSON in $agent_name"
            exit 1
        fi
        echo "config.json is valid"
        
        # check for readme
        if [ ! -f "$agent_dir/README.md" ]; then
            echo "Warning: Missing README.md in $agent_name"
        else
            echo "README.md exists"
        fi
        
        # check for env example
        if [ ! -f "$agent_dir/.env.example" ]; then
            echo "Warning: Missing .env.example in $agent_name"
        else
            echo ".env.example exists"
        fi
    fi
done

echo ""
echo "All agents validated successfully"
