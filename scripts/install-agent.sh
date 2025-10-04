#!/bin/bash

# Install specific agent(s) to ~/.claude/agents/
# Usage: ./install-agent.sh <category>/<agent-name>
# Example: ./install-agent.sh testing/e2e-tester
# Wildcard: ./install-agent.sh testing/*

set -e

AGENT_PATH=$1
SOURCE_DIR="agents/${AGENT_PATH}"

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Help message
show_help() {
  echo "Usage: $0 <category>/<agent-name>"
  echo ""
  echo "Examples:"
  echo "  $0 testing/e2e-tester      # Install specific agent"
  echo "  $0 testing/*               # Install all testing agents"
  echo "  $0 development/backend-developer"
  echo ""
  echo "Available categories:"
  echo "  - testing"
  echo "  - development"
  echo "  - devops"
  echo "  - security"
  echo "  - documentation"
  echo "  - architecture"
  echo ""
  echo "Available agents:"
  find agents -name "agent.md" -type f | sed 's|agents/||' | sed 's|/agent.md||' | sort
}

# Check if argument provided
if [ -z "$AGENT_PATH" ]; then
  echo -e "${RED}❌ ERROR: No agent path provided${NC}"
  echo ""
  show_help
  exit 1
fi

# Show help if requested
if [ "$AGENT_PATH" = "-h" ] || [ "$AGENT_PATH" = "--help" ]; then
  show_help
  exit 0
fi

# Ensure ~/.claude/agents directory exists
mkdir -p ~/.claude/agents

# Handle wildcards (e.g., testing/*)
if [[ $AGENT_PATH == *"*"* ]]; then
  CATEGORY=${AGENT_PATH%/*}
  echo -e "${BLUE}📦 Installing all agents from ${CATEGORY}...${NC}"
  echo ""

  INSTALLED_COUNT=0

  for agent_dir in agents/${CATEGORY}/*/; do
    if [ -d "$agent_dir" ] && [ -f "${agent_dir}agent.md" ]; then
      agent_name=$(basename "$agent_dir")
      echo -e "${GREEN}Installing ${agent_name}...${NC}"

      # Copy agent.md
      cp "${agent_dir}agent.md" ~/.claude/agents/${agent_name}.md

      # Copy examples if available
      if [ -d "${agent_dir}examples" ]; then
        mkdir -p ~/.claude/agents/examples
        cp -r "${agent_dir}examples/"* ~/.claude/agents/examples/ 2>/dev/null || true
      fi

      INSTALLED_COUNT=$((INSTALLED_COUNT + 1))
      echo -e "${GREEN}✅ ${agent_name} installed${NC}"
      echo ""
    fi
  done

  if [ $INSTALLED_COUNT -eq 0 ]; then
    echo -e "${YELLOW}⚠️  No agents found in category: ${CATEGORY}${NC}"
    echo ""
    echo "Available categories with agents:"
    find agents -name "agent.md" -type f | sed 's|agents/||' | sed 's|/.*||' | sort -u
    exit 1
  fi

  echo -e "${GREEN}✅ Installation complete! Installed ${INSTALLED_COUNT} agent(s)${NC}"
  echo ""
  echo "Verify with:"
  echo "  ls ~/.claude/agents/"

else
  # Single agent installation
  agent_name=$(basename "$AGENT_PATH")
  category=$(dirname "$AGENT_PATH")

  # Check if agent exists
  if [ ! -f "${SOURCE_DIR}/agent.md" ]; then
    echo -e "${RED}❌ ERROR: Agent not found: ${SOURCE_DIR}/agent.md${NC}"
    echo ""
    echo "Available agents:"
    find agents -name "agent.md" -type f | sed 's|agents/||' | sed 's|/agent.md||' | sort
    exit 1
  fi

  echo -e "${BLUE}📦 Installing ${agent_name} agent...${NC}"
  echo ""

  # Copy agent.md
  cp "${SOURCE_DIR}/agent.md" ~/.claude/agents/${agent_name}.md
  echo -e "${GREEN}✅ Copied agent configuration${NC}"

  # Copy examples if available
  if [ -d "${SOURCE_DIR}/examples" ]; then
    mkdir -p ~/.claude/agents/examples
    cp -r "${SOURCE_DIR}/examples/"* ~/.claude/agents/examples/ 2>/dev/null || true
    echo -e "${GREEN}✅ Copied example sessions${NC}"
  fi

  # Copy templates if available
  if [ -d "${SOURCE_DIR}/templates" ]; then
    mkdir -p ~/.claude/agents/templates
    cp -r "${SOURCE_DIR}/templates/"* ~/.claude/agents/templates/ 2>/dev/null || true
    echo -e "${GREEN}✅ Copied templates${NC}"
  fi

  echo ""
  echo -e "${GREEN}✅ Installation complete!${NC}"
  echo ""
  echo "Agent installed: ${agent_name}"
  echo "Location: ~/.claude/agents/${agent_name}.md"
  echo ""
  echo "Usage in Claude Code:"
  echo "  \"Use the ${agent_name} agent to [your task]\""
  echo ""
  echo "View agent configuration:"
  echo "  cat ~/.claude/agents/${agent_name}.md"
  echo ""
  echo "Read documentation:"
  echo "  cat agents/${AGENT_PATH}/README.md"
fi

echo ""
echo -e "${BLUE}📚 Next Steps:${NC}"
echo "  1. Try the agent in a Claude Code session"
echo "  2. Read the agent's README: agents/${AGENT_PATH}/README.md"
echo "  3. Review success stories in agents/${AGENT_PATH}/examples/"
echo ""
