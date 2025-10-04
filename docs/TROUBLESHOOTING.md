# Troubleshooting Guide

Common issues and solutions for the Claude Agents SDLC library.

---

## Installation Issues

### Agent Not Found After Installation

**Problem**: Installed agent but Claude Code doesn't recognize it

**Symptoms**:
- Claude Code says "unknown agent"
- Agent not listed when browsing agents
- No response when invoking agent

**Solutions**:

1. **Verify agent file exists**:
```bash
ls -la ~/.claude/agents/[agent-name].md
```

2. **Check YAML frontmatter**:
```bash
head -20 ~/.claude/agents/[agent-name].md
```

Ensure it starts and ends with `---`:
```yaml
---
name: agent-name
description: Description
tools: Bash, Read
model: inherit
---
```

3. **Verify permissions**:
```bash
chmod 644 ~/.claude/agents/[agent-name].md
```

4. **Restart Claude Code** (if using VS Code extension)

---

### Installation Script Permission Denied

**Problem**: Can't run installation scripts

**Symptoms**:
```
bash: ./scripts/install-agent.sh: Permission denied
```

**Solution**:
```bash
chmod +x scripts/*.sh
./scripts/install-agent.sh testing/e2e-tester
```

---

### Wrong Agent Version Installed

**Problem**: Installed old version of agent

**Solution**:
```bash
# Remove old version
rm ~/.claude/agents/[agent-name].md

# Pull latest repository changes
git pull origin main

# Reinstall
./scripts/install-agent.sh [category]/[agent-name]
```

---

## Agent Execution Issues

### Agent Doesn't Start

**Problem**: Agent invoked but nothing happens

**Symptoms**:
- No response from Claude Code
- No error message
- Agent seems ignored

**Solutions**:

1. **Check agent name**:
```
# Wrong
"Use the e2e tester agent"

# Correct
"Use the e2e-tester agent"
```

2. **Be more specific**:
```
# Vague
"Run tests"

# Specific
"Use the e2e-tester agent to run my Playwright tests and fix failures"
```

3. **Check tools are available**:
Agent may need specific tools (Bash, Read, etc.) that aren't available in current context

---

### Agent Runs But Doesn't Complete

**Problem**: Agent starts but stops mid-execution

**Symptoms**:
- Agent begins work
- Stops without finishing
- Partial results returned

**Solutions**:

1. **Exit plan mode if stuck**:
If agent is in planning mode, approve the plan to proceed

2. **Check for errors**:
Look for error messages in agent output

3. **Verify prerequisites**:
- Required files exist
- Dependencies installed
- Correct project structure

4. **Increase timeout** (if using programmatically):
Some tasks may need more time

---

### Agent Makes Wrong Changes

**Problem**: Agent modifies files incorrectly

**Solutions**:

1. **Restore from git**:
```bash
git checkout -- [file-path]
```

2. **Review agent plan first**:
When agent proposes changes, review before approving

3. **Report pattern**:
If agent consistently makes wrong changes, report in GitHub Issues

---

## E2E Tester Specific Issues

### Tests Still Fail After Agent Fix

**Problem**: E2E Tester agent applied fixes but tests still failing

**Causes & Solutions**:

1. **Application Bug (Not Test Bug)**:
   - Agent identified this requires app code fix
   - Review agent's recommendations
   - Fix application code

2. **Incomplete Fix**:
   - Re-run agent: "Continue fixing remaining test failures"
   - Provide more context about expected behavior

3. **Flaky Test**:
   - Test passes sometimes, fails others
   - Add proper waits
   - Fix race conditions

---

### Agent Can't Find Test Files

**Problem**: Agent says no tests found

**Solutions**:

1. **Specify test location**:
```
Run E2E tests in ./tests/e2e/ directory
```

2. **Specify test command**:
```
Run my E2E tests using "npm run test:e2e"
```

3. **Check test framework installed**:
```bash
npm list playwright  # or cypress, jest, etc.
```

---

### Agent Misreads Screenshot

**Problem**: Agent interprets screenshot incorrectly

**Solution**:
- Provide additional context about expected UI
- Describe what should be visible
- Point out specific elements to check

---

## Script Issues

### validate-agents.sh Fails

**Problem**: Validation script reports errors

**Common Errors**:

1. **Missing YAML frontmatter**:
```
❌ ERROR: agent.md does not start with YAML frontmatter (---)
```

**Fix**: Ensure agent.md starts with `---`

2. **Missing required field**:
```
❌ ERROR: Missing 'name' field
```

**Fix**: Add required field to YAML frontmatter

3. **Name mismatch**:
```
⚠️  WARNING: Name mismatch - YAML: 'agent1', Directory: 'agent2'
```

**Fix**: Ensure YAML `name:` matches directory name

---

### update-agents.sh Doesn't Update

**Problem**: Update script says "up to date" but agent is old

**Solutions**:

1. **Pull latest changes first**:
```bash
git pull origin main
./scripts/update-agents.sh
```

2. **Force reinstall**:
```bash
./scripts/install-agent.sh [category]/[agent-name]
```

3. **Check agent file hash**:
```bash
diff agents/[category]/[agent-name]/agent.md ~/.claude/agents/[agent-name].md
```

---

## Repository Issues

### Git Pull Fails

**Problem**: Can't pull latest changes

**Symptoms**:
```
error: Your local changes would be overwritten
```

**Solutions**:

1. **Stash changes**:
```bash
git stash
git pull origin main
git stash pop
```

2. **Commit changes**:
```bash
git add .
git commit -m "Local changes"
git pull origin main
```

3. **Reset (destructive)**:
```bash
git reset --hard origin/main
```

---

### Merge Conflicts

**Problem**: Conflicts when pulling updates

**Solution**:
```bash
# For agent files, usually safe to take remote version
git checkout --theirs agents/[category]/[agent-name]/agent.md
git add .
git commit
```

---

## Performance Issues

### Agent Runs Slowly

**Problem**: Agent takes too long to complete

**Causes & Solutions**:

1. **Large codebase**:
   - Agent searching many files
   - Use Glob to limit search scope
   - Specify exact file paths

2. **Multiple iterations**:
   - Agent trying many fixes
   - Provide more specific guidance
   - Review and approve fixes in batches

3. **Network delays**:
   - WebFetch or external API calls
   - Check network connection
   - Use local alternatives if available

---

### High Resource Usage

**Problem**: Agent using too much memory/CPU

**Solution**:
- Close other applications
- Limit file reads (don't read entire large files)
- Use Grep instead of reading all files

---

## Integration Issues

### Agent Can't Access Files

**Problem**: Permission denied when accessing files

**Solutions**:

1. **Check file permissions**:
```bash
ls -la [file-path]
chmod 644 [file-path]  # Make readable
```

2. **Run from project root**:
Ensure Claude Code is running from correct directory

3. **Check .gitignore**:
Agent might be trying to access ignored files

---

### Tool Not Available

**Problem**: Agent tries to use unavailable tool

**Symptoms**:
```
Error: Tool 'WebFetch' not available in this context
```

**Solutions**:

1. **Use alternative tool**:
- WebFetch → Read (for local files)
- Bash (grep) → Grep tool

2. **Update agent to use available tools**:
Edit agent.md to use different tools

---

## Common Error Messages

### "File has not been read yet"

**Problem**: Trying to edit file without reading first

**Solution**:
Agent will automatically read before editing. If you see this, report as bug.

---

### "Agent not found: [name]"

**Problem**: Agent name incorrect or not installed

**Solutions**:
1. Check installed agents: `ls ~/.claude/agents/`
2. Verify exact name (use kebab-case)
3. Reinstall if needed

---

### "YAML parsing error"

**Problem**: Invalid YAML frontmatter

**Solution**:
```bash
# Validate YAML
head -20 ~/.claude/agents/[agent-name].md

# Check for:
# - Opening --- on line 1
# - Closing --- within first 20 lines
# - Proper field formatting (key: value)
# - No tabs (use spaces)
```

---

## Platform-Specific Issues

### macOS

**Issue**: Permission denied in Home directory

**Solution**:
```bash
# Ensure ~/.claude directory is accessible
chmod 755 ~/.claude
chmod 755 ~/.claude/agents
```

---

### Linux

**Issue**: Scripts don't execute

**Solution**:
```bash
# Make scripts executable
chmod +x scripts/*.sh

# Ensure bash is in PATH
which bash
```

---

### Windows (WSL)

**Issue**: Line endings cause errors

**Solution**:
```bash
# Convert line endings
dos2unix scripts/*.sh

# Or reinstall with git:
git clone https://github.com/ATC/claude-agents-sdlc.git
```

---

## Getting Help

### Before Asking

1. **Check this guide** for common issues
2. **Search GitHub Issues** for similar problems
3. **Review agent documentation** in agent's README.md
4. **Try the validation script**: `./scripts/validate-agents.sh`

### Where to Ask

1. **Slack**: `#claude-agents` (fastest response)
   - For usage questions
   - Quick troubleshooting
   - General discussion

2. **GitHub Issues**: [Create issue](https://github.com/ATC/claude-agents-sdlc/issues)
   - For bugs
   - Feature requests
   - Documentation improvements

3. **Email**: claude-agents@atc.com
   - For sensitive issues
   - Account/access problems

### What to Include

When reporting issues:

```markdown
**Agent**: [agent-name]
**Version**: [version from CHANGELOG]
**Platform**: macOS | Linux | Windows (WSL)
**Claude Code Version**: [version]

**Issue Description**:
[Clear description of problem]

**Steps to Reproduce**:
1. [Step 1]
2. [Step 2]
3. [Step 3]

**Expected Behavior**:
[What should happen]

**Actual Behavior**:
[What actually happens]

**Error Messages**:
```
[Paste error messages]
```

**Screenshots** (if applicable):
[Attach screenshots]
```

---

## FAQ

### Q: Agent is too chatty, how to make it more concise?
**A**: Agents follow Claude Code's verbosity settings. This is controlled by user preferences, not individual agent settings.

### Q: Can I customize an agent for my needs?
**A**: Yes! Edit `~/.claude/agents/[agent-name].md` to customize behavior. Consider contributing improvements back to the repo.

### Q: How do I uninstall an agent?
**A**: `rm ~/.claude/agents/[agent-name].md`

### Q: Will updating repository overwrite my customizations?
**A**: Yes. Backup custom agents before updating: `cp ~/.claude/agents/[agent-name].md ~/.claude/agents/[agent-name].md.backup`

### Q: Agent worked before, now it doesn't. Why?
**A**: Check if:
- Repository was updated (run `./scripts/update-agents.sh`)
- Project structure changed
- Dependencies were updated
- Claude Code was updated

---

## Advanced Troubleshooting

### Debug Mode

To see detailed agent execution:

1. **Check Claude Code logs** (location varies by platform)
2. **Add debug output to agent**:
```markdown
[In agent.md, add:]
Always output:
- What files you're reading
- What patterns you're searching for
- What changes you're making
```

### Manual Validation

```bash
# Validate repository structure
tree agents/ | head -20

# Check agent YAML
for agent in agents/*/*/agent.md; do
  echo "=== $agent ==="
  head -10 "$agent"
done

# Verify installation
ls -la ~/.claude/agents/

# Check script syntax
bash -n scripts/install-agent.sh
```

---

## Maintenance Tasks

### Monthly Maintenance

```bash
# Update repository
git pull origin main

# Update all installed agents
./scripts/update-agents.sh

# Validate all agents
./scripts/validate-agents.sh

# Check for new agents
cat README.md | grep "Status.*Available"
```

### Quarterly Review

- Review agent usage metrics
- Update based on team feedback
- Add new patterns discovered
- Contribute improvements

---

**Still having issues?** Join `#claude-agents` on Slack or [create a GitHub issue](https://github.com/ATC/claude-agents-sdlc/issues).

[← Back to README](../README.md) | [Best Practices →](BEST-PRACTICES.md) | [SDLC Coverage →](SDLC-COVERAGE.md)
