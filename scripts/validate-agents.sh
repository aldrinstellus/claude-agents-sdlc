#!/bin/bash

# Validate agent configurations
# Usage: ./validate-agents.sh

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}   Validating Claude Agent Configurations${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

FAILED=0
WARNINGS=0
TOTAL_AGENTS=0

# Validate YAML frontmatter
echo -e "${BLUE}🔍 Validating YAML Frontmatter...${NC}"
echo ""

for agent_file in agents/*/*/agent.md; do
  if [ -f "$agent_file" ]; then
    TOTAL_AGENTS=$((TOTAL_AGENTS + 1))
    agent_path=$(echo "$agent_file" | sed 's|agents/||' | sed 's|/agent.md||')
    echo -e "Checking: ${agent_path}"

    # Check if file starts with ---
    if ! head -n 1 "$agent_file" | grep -q "^---$"; then
      echo -e "  ${RED}❌ ERROR: Does not start with YAML frontmatter (---)${NC}"
      FAILED=1
      continue
    fi

    # Check if frontmatter is closed with ---
    if ! head -n 20 "$agent_file" | tail -n +2 | grep -q "^---$"; then
      echo -e "  ${RED}❌ ERROR: Frontmatter not properly closed with ---${NC}"
      FAILED=1
      continue
    fi

    # Extract frontmatter (macOS and Linux compatible)
    frontmatter=$(sed -n '/^---$/,/^---$/p' "$agent_file" | sed '$d' | tail -n +2)

    # Check required fields
    if ! echo "$frontmatter" | grep -q "^name:"; then
      echo -e "  ${RED}❌ ERROR: Missing 'name' field${NC}"
      FAILED=1
    fi

    if ! echo "$frontmatter" | grep -q "^description:"; then
      echo -e "  ${RED}❌ ERROR: Missing 'description' field${NC}"
      FAILED=1
    fi

    if ! echo "$frontmatter" | grep -q "^tools:"; then
      echo -e "  ${RED}❌ ERROR: Missing 'tools' field${NC}"
      FAILED=1
    fi

    # Extract name and validate it matches directory
    agent_name=$(echo "$frontmatter" | grep "^name:" | sed 's/name: *//' | tr -d '"' | tr -d "'")
    dir_name=$(basename "$(dirname "$agent_file")")

    if [ "$agent_name" != "$dir_name" ]; then
      echo -e "  ${YELLOW}⚠️  WARNING: Name mismatch - YAML: '${agent_name}', Directory: '${dir_name}'${NC}"
      WARNINGS=$((WARNINGS + 1))
    fi

    # Validate tools field
    tools=$(echo "$frontmatter" | grep "^tools:" | sed 's/tools: *//')
    if [ -n "$tools" ]; then
      valid_tools="Bash|Read|Write|Edit|Glob|Grep|WebFetch|WebSearch|Task|SlashCommand|TodoWrite|NotebookEdit"
      for tool in $(echo "$tools" | tr ',' '\n' | sed 's/^ *//'); do
        if ! echo "$tool" | grep -Eq "^($valid_tools)$"; then
          echo -e "  ${YELLOW}⚠️  WARNING: Unknown tool: '${tool}'${NC}"
          WARNINGS=$((WARNINGS + 1))
        fi
      done
    fi

    if [ $FAILED -eq 0 ]; then
      echo -e "  ${GREEN}✅ Valid${NC}"
    fi

    echo ""
  fi
done

# Validate directory structure
echo -e "${BLUE}🔍 Validating Directory Structure...${NC}"
echo ""

for agent_dir in agents/*/*/; do
  if [ -d "$agent_dir" ]; then
    agent_path=$(echo "$agent_dir" | sed 's|agents/||' | sed 's|/$||')
    category=$(dirname "$agent_path")
    agent_name=$(basename "$agent_path")

    echo "Checking: ${agent_path}"

    # Check for required agent.md
    if [ ! -f "${agent_dir}agent.md" ]; then
      # Check if this is a placeholder agent (has README but no agent.md)
      if [ -f "${agent_dir}README.md" ]; then
        echo -e "  ${YELLOW}⚠️  PLACEHOLDER: Missing agent.md (placeholder agent - OK)${NC}"
        WARNINGS=$((WARNINGS + 1))
      else
        echo -e "  ${RED}❌ ERROR: Missing agent.md${NC}"
        FAILED=1
      fi
    else
      echo -e "  ${GREEN}✅ agent.md present${NC}"
    fi

    # Check for recommended files
    if [ ! -f "${agent_dir}README.md" ]; then
      echo -e "  ${YELLOW}⚠️  WARNING: Missing README.md${NC}"
      WARNINGS=$((WARNINGS + 1))
    else
      echo -e "  ${GREEN}✅ README.md present${NC}"
    fi

    if [ ! -f "${agent_dir}CHANGELOG.md" ]; then
      echo -e "  ${YELLOW}⚠️  WARNING: Missing CHANGELOG.md${NC}"
      WARNINGS=$((WARNINGS + 1))
    else
      echo -e "  ${GREEN}✅ CHANGELOG.md present${NC}"
    fi

    # Check for examples directory
    if [ ! -d "${agent_dir}examples" ]; then
      echo -e "  ${YELLOW}⚠️  WARNING: No examples directory${NC}"
      WARNINGS=$((WARNINGS + 1))
    else
      example_count=$(find "${agent_dir}examples" -type f -name "*.md" | wc -l)
      if [ $example_count -eq 0 ]; then
        echo -e "  ${YELLOW}⚠️  WARNING: examples directory is empty${NC}"
        WARNINGS=$((WARNINGS + 1))
      else
        echo -e "  ${GREEN}✅ ${example_count} example(s) found${NC}"
      fi
    fi

    # Validate category
    valid_categories="testing|development|devops|security|documentation|architecture"
    if ! echo "$category" | grep -Eq "^($valid_categories)$"; then
      echo -e "  ${YELLOW}⚠️  WARNING: Non-standard category: '${category}'${NC}"
      WARNINGS=$((WARNINGS + 1))
    fi

    echo ""
  fi
done

# Summary
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "${BLUE}📊 Validation Summary:${NC}"
echo "  Total agents: ${TOTAL_AGENTS}"
echo "  Errors: ${FAILED}"
echo "  Warnings: ${WARNINGS}"
echo ""

if [ $FAILED -eq 0 ] && [ $WARNINGS -eq 0 ]; then
  echo -e "${GREEN}✅ All validations passed!${NC}"
  echo ""
  echo "Your agent library is in excellent shape! 🎉"
  exit 0
elif [ $FAILED -eq 0 ]; then
  echo -e "${YELLOW}⚠️  Validation passed with ${WARNINGS} warning(s)${NC}"
  echo ""
  echo "Consider addressing warnings to improve agent quality."
  exit 0
else
  echo -e "${RED}❌ Validation failed with ${FAILED} error(s)${NC}"
  echo ""
  echo "Please fix the errors above before committing."
  exit 1
fi
