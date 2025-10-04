#!/bin/bash

# Update installed agents to latest version from repository
# Usage: ./update-agents.sh

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}   Updating Installed Claude Agents${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# Check if we're in a git repository
if [ ! -d ".git" ]; then
  echo -e "${RED}❌ ERROR: Not in a git repository${NC}"
  echo "Please run this script from the claude-agents-sdlc directory"
  exit 1
fi

# Pull latest changes
echo -e "${BLUE}📥 Pulling latest changes from repository...${NC}"
git pull origin main

if [ $? -ne 0 ]; then
  echo -e "${YELLOW}⚠️  Failed to pull latest changes${NC}"
  echo "You may need to commit or stash local changes first"
  exit 1
fi

echo -e "${GREEN}✅ Repository updated${NC}"
echo ""

# Check if agents directory exists
if [ ! -d ~/.claude/agents ]; then
  echo -e "${YELLOW}⚠️  No agents installed yet${NC}"
  echo "Install agents first with: ./scripts/install-all.sh"
  exit 0
fi

echo -e "${BLUE}🔄 Updating installed agents...${NC}"
echo ""

UPDATED_COUNT=0
NOT_FOUND_COUNT=0
NO_UPDATE_COUNT=0

# Iterate through installed agents
for agent_file in ~/.claude/agents/*.md; do
  if [ -f "$agent_file" ]; then
    agent_name=$(basename "$agent_file" .md)

    # Find matching agent in repository
    repo_agent=$(find agents -name "agent.md" -path "*/$agent_name/agent.md" 2>/dev/null | head -1)

    if [ -n "$repo_agent" ]; then
      # Check if agent has changed
      if ! cmp -s "$repo_agent" "$agent_file"; then
        echo -e "${GREEN}Updating ${agent_name}...${NC}"
        cp "$repo_agent" "$agent_file"

        # Update examples if they exist
        agent_dir=$(dirname "$repo_agent")
        if [ -d "${agent_dir}/examples" ]; then
          mkdir -p ~/.claude/agents/examples
          cp -r "${agent_dir}/examples/"* ~/.claude/agents/examples/ 2>/dev/null || true
        fi

        # Update templates if they exist
        if [ -d "${agent_dir}/templates" ]; then
          mkdir -p ~/.claude/agents/templates
          cp -r "${agent_dir}/templates/"* ~/.claude/agents/templates/ 2>/dev/null || true
        fi

        # Show version if CHANGELOG exists
        if [ -f "${agent_dir}/CHANGELOG.md" ]; then
          version=$(grep -m 1 "## \[" "${agent_dir}/CHANGELOG.md" | sed 's/## \[\(.*\)\].*/\1/' || echo "unknown")
          echo -e "  Updated to version: ${version}"
        fi

        UPDATED_COUNT=$((UPDATED_COUNT + 1))
      else
        echo -e "${BLUE}${agent_name} is already up to date${NC}"
        NO_UPDATE_COUNT=$((NO_UPDATE_COUNT + 1))
      fi
    else
      echo -e "${YELLOW}⚠️  ${agent_name} not found in repository${NC}"
      echo -e "  (Agent may have been removed or renamed)"
      NOT_FOUND_COUNT=$((NOT_FOUND_COUNT + 1))
    fi
  fi
done

echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# Summary
echo -e "${BLUE}📊 Update Summary:${NC}"
echo "  Agents updated: ${UPDATED_COUNT}"
echo "  Agents up to date: ${NO_UPDATE_COUNT}"

if [ $NOT_FOUND_COUNT -gt 0 ]; then
  echo -e "  ${YELLOW}Agents not found in repo: ${NOT_FOUND_COUNT}${NC}"
fi

echo ""

if [ $UPDATED_COUNT -gt 0 ]; then
  echo -e "${GREEN}✅ Update complete! ${UPDATED_COUNT} agent(s) updated${NC}"
  echo ""
  echo -e "${BLUE}📚 What's New:${NC}"
  echo "  Review changelogs for details:"
  for agent_file in ~/.claude/agents/*.md; do
    if [ -f "$agent_file" ]; then
      agent_name=$(basename "$agent_file" .md)
      repo_agent=$(find agents -name "agent.md" -path "*/$agent_name/agent.md" 2>/dev/null | head -1)
      if [ -n "$repo_agent" ]; then
        agent_dir=$(dirname "$repo_agent")
        if [ -f "${agent_dir}/CHANGELOG.md" ]; then
          echo "  • ${agent_name}: cat ${agent_dir}/CHANGELOG.md"
        fi
      fi
    fi
  done
else
  echo -e "${GREEN}✅ All agents are already up to date!${NC}"
fi

echo ""
echo -e "${BLUE}🔍 Verify installation:${NC}"
echo "  ls -la ~/.claude/agents/"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
