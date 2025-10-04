#!/bin/bash

# Install all agents from all categories
# Usage: ./install-all.sh

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}   Installing All Claude SDLC Agents${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

# Ensure ~/.claude/agents directory exists
mkdir -p ~/.claude/agents

TOTAL_INSTALLED=0
CATEGORIES_WITH_AGENTS=0

# Iterate through all categories
for category_dir in agents/*/; do
  if [ -d "$category_dir" ]; then
    category=$(basename "$category_dir")
    agent_count=$(find "$category_dir" -name "agent.md" | wc -l)

    if [ $agent_count -gt 0 ]; then
      echo -e "${BLUE}📦 Installing ${category} agents...${NC}"
      CATEGORIES_WITH_AGENTS=$((CATEGORIES_WITH_AGENTS + 1))

      # Use the install-agent script for each category
      ./scripts/install-agent.sh "${category}/*" 2>&1 | grep -E "Installing |✅ " || true

      TOTAL_INSTALLED=$((TOTAL_INSTALLED + agent_count))
      echo ""
    else
      echo -e "${YELLOW}⏭️  Skipping ${category} (no agents yet - coming soon!)${NC}"
      echo ""
    fi
  fi
done

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

if [ $TOTAL_INSTALLED -gt 0 ]; then
  echo -e "${GREEN}✅ All agents installed successfully!${NC}"
  echo ""
  echo -e "${BLUE}📊 Installation Summary:${NC}"
  echo "  Total agents installed: ${TOTAL_INSTALLED}"
  echo "  Categories with agents: ${CATEGORIES_WITH_AGENTS}"
  echo ""
  echo -e "${BLUE}📁 Installed agents:${NC}"
  ls -1 ~/.claude/agents/*.md 2>/dev/null | xargs -n1 basename | sort || echo "  (none found - this shouldn't happen!)"
  echo ""
  echo -e "${BLUE}📚 Documentation:${NC}"
  echo "  • Main README: cat README.md"
  echo "  • Installation guide: cat INSTALLATION.md"
  echo "  • Agent-specific docs: cat agents/<category>/<agent>/README.md"
  echo ""
  echo -e "${BLUE}🚀 Usage:${NC}"
  echo "  In any Claude Code session, use agents by name:"
  echo "  \"Use the e2e-tester agent to run my tests\""
  echo "  \"Debug my tests with the e2e-tester agent\""
  echo ""
  echo -e "${BLUE}🔄 Keeping Agents Updated:${NC}"
  echo "  Run: ./scripts/update-agents.sh"
  echo ""
  echo -e "${GREEN}Happy coding! 🎉${NC}"
else
  echo -e "${YELLOW}⚠️  No agents installed${NC}"
  echo ""
  echo "This might mean:"
  echo "  1. No agents have been created yet"
  echo "  2. Agent directory structure is incorrect"
  echo ""
  echo "Check available agents:"
  echo "  find agents -name 'agent.md' -type f"
fi

echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
