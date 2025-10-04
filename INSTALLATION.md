# Installation Guide - Claude Agents SDLC

Complete guide for installing and configuring Claude Code agents from the team library.

---

## Prerequisites

### Required
- **Claude Code CLI** installed and configured
- **Git** (version 2.x or higher)
- **Bash** shell (macOS, Linux, or WSL on Windows)
- **Unix-based system** (macOS or Linux)

### Optional
- **GitHub account** with access to ATC organization
- **Claude Code** active session for immediate testing

---

## Installation Methods

### Method 1: Install Single Agent (Recommended for First Time)

Install a specific agent by category and name:

```bash
# Clone repository
git clone https://github.com/ATC/claude-agents-sdlc.git
cd claude-agents-sdlc

# Install E2E testing agent
./scripts/install-agent.sh testing/e2e-tester

# Verify installation
ls ~/.claude/agents/
```

**Expected output**:
```
e2e-tester.md
```

**Time saved**: ~30 hrs/month per developer

---

### Method 2: Install All Agents in a Category

Install all agents from a specific category (e.g., all testing agents):

```bash
./scripts/install-agent.sh testing/*
```

**What gets installed**:
- All agents from `agents/testing/` directory
- Currently: `e2e-tester`
- Future: `unit-tester`, `integration-tester`, `performance-tester`

**Expected output**:
```
Installing e2e-tester...
✅ Installation complete!
Verify with: ls ~/.claude/agents/
```

---

### Method 3: Install All Agents (All Categories)

Install every agent from the library:

```bash
./scripts/install-all.sh
```

**What gets installed**:
- All agents from all categories
- Copies all `agent.md` files to `~/.claude/agents/`
- Copies all example sessions to `~/.claude/agents/examples/`

**Expected output**:
```
Installing all Claude SDLC agents...
📦 Installing testing agents...
Installing e2e-tester...
📦 Installing development agents...
(none yet - coming Q1 2025)
📦 Installing devops agents...
(none yet - coming Q2 2025)

✅ All agents installed!
Installed agents:
e2e-tester.md
```

**Time saved**: 155+ hrs/month team-wide (when all agents released)

---

### Method 4: Manual Installation

For advanced users or when automation fails:

```bash
# Install specific agent
cp agents/testing/e2e-tester/agent.md ~/.claude/agents/e2e-tester.md

# Install examples (optional)
mkdir -p ~/.claude/agents/examples
cp -r agents/testing/e2e-tester/examples/* ~/.claude/agents/examples/
```

---

## Verification

### Verify Agent Installation

```bash
# List installed agents
ls -la ~/.claude/agents/

# View agent configuration
cat ~/.claude/agents/e2e-tester.md
```

**Expected output**:
```
---
name: e2e-tester
description: Specialized agent for running, debugging, and fixing Playwright E2E tests
tools: Bash, Read, Grep, Glob, Edit, Write
model: inherit
---

You are an **E2E Testing Specialist**...
```

### Test Agent in Claude Code

Open any Claude Code session and try:

```
Use the e2e-tester agent to analyze my test suite
```

**Expected behavior**:
- Claude Code recognizes the agent
- Agent starts analyzing test files
- Provides systematic debugging approach

---

## Directory Structure

### After Installation

```
~/.claude/
└── agents/
    ├── e2e-tester.md                     # Agent configuration
    └── examples/                         # Success stories (optional)
        └── e2e-test-session-2025-01.md   # E2E debugging example
```

### Repository Structure

```
claude-agents-sdlc/
├── agents/
│   ├── testing/
│   │   └── e2e-tester/
│   │       ├── agent.md                 # Source agent config
│   │       ├── README.md                # Agent documentation
│   │       ├── CHANGELOG.md             # Version history
│   │       ├── examples/
│   │       │   └── e2e-test-session-2025-01.md
│   │       └── templates/               # Test templates
│   ├── development/                     # Coming Q1 2025
│   ├── devops/                          # Coming Q2 2025
│   └── security/                        # Coming Q2 2025
├── scripts/
│   ├── install-agent.sh                 # Single agent installer
│   ├── install-all.sh                   # All agents installer
│   ├── update-agents.sh                 # Update installed agents
│   └── validate-agents.sh               # Validate agent configs
└── docs/
    ├── SDLC-COVERAGE.md
    ├── BEST-PRACTICES.md
    └── TROUBLESHOOTING.md
```

---

## Updating Agents

Keep your installed agents up to date with the latest improvements:

```bash
# Navigate to repository
cd claude-agents-sdlc

# Pull latest changes
git pull origin main

# Update all installed agents
./scripts/update-agents.sh
```

**What it does**:
1. Pulls latest repository changes
2. Finds all agents installed in `~/.claude/agents/`
3. Updates each one from the repository source
4. Preserves your local customizations if you've edited agents

**Expected output**:
```
Updating installed agents...
Already up to date.
Updating e2e-tester...
✅ Update complete!
```

---

## Advanced Configuration

### Custom Installation Directory

If you don't want agents in `~/.claude/agents/`:

```bash
# Define custom directory
export CLAUDE_AGENTS_DIR=~/my-custom-agents

# Install agent
cp agents/testing/e2e-tester/agent.md $CLAUDE_AGENTS_DIR/e2e-tester.md
```

**Note**: You'll need to configure Claude Code to look in your custom directory.

### Selective Agent Installation

Install only specific agents by creating a custom script:

```bash
#!/bin/bash
# install-my-agents.sh

# Install only agents I need
./scripts/install-agent.sh testing/e2e-tester
./scripts/install-agent.sh development/backend-developer  # When available
./scripts/install-agent.sh security/security-auditor      # When available
```

---

## Team Onboarding

### New Team Member Setup (5 minutes)

```bash
# 1. Clone repository
git clone https://github.com/ATC/claude-agents-sdlc.git
cd claude-agents-sdlc

# 2. Read documentation
cat README.md
cat INSTALLATION.md

# 3. Install desired agents
./scripts/install-agent.sh testing/e2e-tester

# 4. Verify installation
ls ~/.claude/agents/

# 5. Test agent (in Claude Code session)
# "Run my E2E tests and fix any failures"
```

**Onboarding checklist**:
- [ ] Clone repository
- [ ] Read README.md
- [ ] Install first agent (E2E Tester recommended)
- [ ] Verify installation
- [ ] Test agent in a project
- [ ] Join `#claude-agents` Slack channel
- [ ] Review success stories

---

## Troubleshooting

### Agent Not Found

**Problem**: Claude Code doesn't recognize installed agent

**Solution**:
```bash
# Verify agent file exists
ls ~/.claude/agents/e2e-tester.md

# Check YAML frontmatter is valid
head -10 ~/.claude/agents/e2e-tester.md

# Ensure frontmatter starts and ends with ---
```

**Expected**:
```yaml
---
name: e2e-tester
description: Specialized agent for running, debugging, and fixing Playwright E2E tests
tools: Bash, Read, Grep, Glob, Edit, Write
model: inherit
---
```

### Installation Script Permission Error

**Problem**: `Permission denied` when running installation scripts

**Solution**:
```bash
# Make scripts executable
chmod +x scripts/*.sh

# Try installation again
./scripts/install-agent.sh testing/e2e-tester
```

### Agent Installed But Not Working

**Problem**: Agent installed but doesn't perform correctly

**Solution**:
```bash
# Re-install agent
./scripts/install-agent.sh testing/e2e-tester

# Verify agent content is complete
wc -l ~/.claude/agents/e2e-tester.md
# Should show ~239 lines for e2e-tester

# Check for syntax errors
cat ~/.claude/agents/e2e-tester.md | head -20
```

### Multiple Versions Conflict

**Problem**: Different versions of same agent installed

**Solution**:
```bash
# Remove old version
rm ~/.claude/agents/e2e-tester.md

# Install fresh copy
./scripts/install-agent.sh testing/e2e-tester

# Verify version
grep "## \[" agents/testing/e2e-tester/CHANGELOG.md | head -1
```

---

## Uninstallation

### Remove Specific Agent

```bash
rm ~/.claude/agents/e2e-tester.md
```

### Remove All Agents

```bash
rm -rf ~/.claude/agents/*.md
```

### Remove Examples

```bash
rm -rf ~/.claude/agents/examples/
```

---

## System Requirements

### Disk Space
- **Per Agent**: ~10-50 KB
- **All Agents** (when complete): <1 MB
- **With Examples**: ~2 MB

### Compatibility
- **macOS**: ✅ Fully supported
- **Linux**: ✅ Fully supported
- **Windows**: ✅ Supported via WSL (Windows Subsystem for Linux)
- **Windows (native)**: ⚠️ Manual installation only

---

## Security Considerations

### Agent Source Validation

Always install agents from the official ATC repository:

```bash
# Verify repository URL
git remote -v
# Should show: https://github.com/ATC/claude-agents-sdlc.git
```

### Agent Content Review

Before installing, review agent content:

```bash
# View agent before installing
cat agents/testing/e2e-tester/agent.md

# Check CHANGELOG for recent changes
cat agents/testing/e2e-tester/CHANGELOG.md
```

### Trusted Sources Only

- ✅ Install from official ATC repository
- ✅ Review agent code before installation
- ❌ Don't install agents from unknown sources
- ❌ Don't modify agent configs unless you understand impact

---

## Next Steps

After successful installation:

1. **Read Agent Documentation**: `agents/<category>/<agent-name>/README.md`
2. **Review Success Stories**: `agents/<category>/<agent-name>/examples/`
3. **Test in Project**: Try agent in your current work
4. **Share Feedback**: Report results in `#claude-agents` Slack
5. **Contribute**: Add your own success stories

---

## Getting Help

### Documentation
- [README.md](README.md) - Project overview
- [TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) - Common issues
- [BEST-PRACTICES.md](docs/BEST-PRACTICES.md) - Agent usage tips

### Team Support
- **Slack**: `#claude-agents` channel
- **GitHub Issues**: Report bugs or request features
- **Email**: claude-agents@atc.com

---

## Installation Metrics

Track your agent installation and usage:

| Metric | How to Check | Target |
|--------|--------------|--------|
| Agents Installed | `ls ~/.claude/agents/ \| wc -l` | 1+ for new users |
| Time to Install | Stopwatch | <5 minutes |
| Successful First Use | Agent responds to query | Same day as install |
| Time Saved (Monthly) | Manual tracking | 30+ hrs/month (E2E Tester) |

---

**Installation Complete! 🎉**

You're now ready to use Claude Code agents across all your projects. Start with the E2E Tester and watch your productivity soar!

[← Back to README](README.md) | [View Available Agents →](README.md#available-agents) | [Contributing Guide →](CONTRIBUTING.md)
