# Contributing to Claude Agents SDLC

Thank you for contributing to the ATC team's agent library! This guide will help you add new agents, improve existing ones, and share your success stories.

---

## Table of Contents

1. [Getting Started](#getting-started)
2. [Agent Development Process](#agent-development-process)
3. [Quality Standards](#quality-standards)
4. [Submission Process](#submission-process)
5. [Code Review Criteria](#code-review-criteria)
6. [Success Story Guidelines](#success-story-guidelines)

---

## Getting Started

### Prerequisites

- Access to ATC GitHub organization
- Claude Code CLI installed and configured
- Understanding of agent YAML frontmatter format
- Experience using at least one existing agent

### Repository Setup

```bash
# Fork and clone
git clone https://github.com/ATC/claude-agents-sdlc.git
cd claude-agents-sdlc

# Create feature branch
git checkout -b agent/my-new-agent

# Verify structure
tree agents/
```

---

## Agent Development Process

### Step 1: Choose Agent Category

Select the appropriate SDLC phase for your agent:

```
agents/
├── testing/           # Test automation, debugging, quality assurance
├── development/       # Code generation, API building, component creation
├── devops/           # CI/CD, deployment, infrastructure
├── security/         # Vulnerability scanning, compliance, auditing
├── documentation/    # Doc generation, API docs, user guides
└── architecture/     # System design, database schema, planning
```

**If unsure**, ask in `#claude-agents` Slack channel.

### Step 2: Use the Agent Template

```bash
# Copy template
cp templates/agent-template.md agents/<category>/<agent-name>/agent.md

# Create directory structure
mkdir -p agents/<category>/<agent-name>/{examples,templates}

# Create supporting files
touch agents/<category>/<agent-name>/{README.md,CHANGELOG.md}
```

### Step 3: Configure Agent Frontmatter

Edit the YAML frontmatter in `agent.md`:

```yaml
---
name: my-agent-name
description: Brief description of when to use this agent (one line)
tools: Bash, Read, Grep, Glob, Edit, Write  # Adjust based on needs
model: inherit  # Use default Claude model
---
```

**Important**:
- `name`: Use kebab-case, match directory name
- `description`: Clear, concise (1 line max)
- `tools`: Only include tools the agent needs
- `model`: Almost always use `inherit`

### Step 4: Write Agent Instructions

Follow this proven structure:

```markdown
You are a **[Agent Title]** specialized in [primary function].

## Core Responsibilities

1. **[Responsibility 1]**: [Description]
2. **[Responsibility 2]**: [Description]
3. **[Responsibility 3]**: [Description]

## Systematic Workflow

### Phase 1: [Discovery/Analysis/Setup]
[What the agent does in this phase]

### Phase 2: [Execution/Processing/Building]
[What the agent does in this phase]

### Phase 3: [Validation/Reporting/Delivery]
[What the agent does in this phase]

## Common Patterns

### Pattern 1: [Issue Type]
**Problem**: [Description]
**Detection**: [How to identify]
**Solution**: [How to fix]

### Pattern 2: [Issue Type]
**Problem**: [Description]
**Detection**: [How to identify]
**Solution**: [How to fix]

## Tool Usage Guidelines

### Bash
- [When to use]
- [What commands to run]
- [Expected outputs]

### Read
- [What files to read]
- [How to analyze content]

### Edit
- [What to edit]
- [How to apply changes]

## Best Practices

1. [Practice 1]
2. [Practice 2]
3. [Practice 3]

## Success Criteria

✅ [Criterion 1]
✅ [Criterion 2]
✅ [Criterion 3]
```

**See**: `agents/testing/e2e-tester/agent.md` for a complete example

### Step 5: Document the Agent

Create `README.md` for the agent:

```markdown
# [Agent Name] Agent

[Brief description of what the agent does]

## Installation

```bash
./scripts/install-agent.sh <category>/<agent-name>
```

## Usage

In any Claude Code session:
```
[Example usage command]
```

## Capabilities

- [Capability 1]
- [Capability 2]
- [Capability 3]

## Success Stories

- [Project Name](examples/example-name.md) - [Brief result]

## Version History

See [CHANGELOG.md](CHANGELOG.md)
```

### Step 6: Create Success Story

Use the example template:

```bash
cp templates/example-template.md agents/<category>/<agent-name>/examples/my-success-story.md
```

**Required sections**:
- Project context
- Initial state (metrics)
- Agent workflow
- Fixes/changes applied
- Final state (metrics)
- Time saved

**See**: `agents/testing/e2e-tester/examples/e2e-test-session-2025-01.md` for a complete example

### Step 7: Create CHANGELOG

Document version history:

```markdown
# Changelog

## [1.0.0] - YYYY-MM-DD

### Added
- Initial release of [Agent Name] Agent
- [Capability 1]
- [Capability 2]
- [Capability 3]

### Frameworks Supported
- [Framework 1] (primary)
- [Framework 2] (adapts)
```

---

## Quality Standards

### Agent Requirements

✅ **Must Have**:
- Valid YAML frontmatter
- Clear, concise description
- Systematic workflow (3+ phases)
- At least 3 common patterns documented
- Tool usage guidelines for all declared tools
- Success criteria clearly defined
- At least 1 success story with metrics

✅ **Should Have**:
- 5+ common patterns
- Multiple success stories
- Templates for common use cases
- Troubleshooting section
- Framework compatibility notes

✅ **Nice to Have**:
- Animated demos/GIFs
- Video walkthroughs
- Integration with other agents
- Advanced configuration options

### Documentation Requirements

- **README.md**: Complete usage guide
- **CHANGELOG.md**: Version history with semantic versioning
- **Examples**: At least 1 detailed success story
- **Templates**: Reusable templates for common tasks

### Testing Requirements

Before submitting:

```bash
# 1. Validate YAML frontmatter
head -10 agents/<category>/<agent-name>/agent.md | grep "^---$"

# 2. Test agent locally
cp agents/<category>/<agent-name>/agent.md ~/.claude/agents/<agent-name>.md

# 3. Use agent in a real project
# In Claude Code: "Use the <agent-name> agent to [task]"

# 4. Validate markdown
./scripts/validate-agents.sh

# 5. Run installation script
./scripts/install-agent.sh <category>/<agent-name>
```

---

## Submission Process

### 1. Create Pull Request

```bash
# Ensure you're on feature branch
git checkout agent/my-new-agent

# Add files
git add agents/<category>/<agent-name>/

# Commit with descriptive message
git commit -m "Add [Agent Name] agent for [use case]

- Initial release (v1.0.0)
- Supports [frameworks/tools]
- Includes success story from [project]
- Saves ~XX hrs/month"

# Push to GitHub
git push origin agent/my-new-agent
```

### 2. PR Template

Use this template for your pull request:

```markdown
## Agent Information

**Name**: [Agent Name]
**Category**: [testing/development/devops/security/documentation/architecture]
**Version**: 1.0.0

## Description

[Brief description of what the agent does and why it's useful]

## Capabilities

- [Capability 1]
- [Capability 2]
- [Capability 3]

## Success Story

- **Project**: [Project Name]
- **Initial State**: [Metrics before using agent]
- **Final State**: [Metrics after using agent]
- **Time Saved**: ~XX hours/month

## Testing

- [ ] Agent tested in real project
- [ ] YAML frontmatter validated
- [ ] Installation script tested
- [ ] Success story documented
- [ ] README.md complete
- [ ] CHANGELOG.md created

## Checklist

- [ ] Agent follows template structure
- [ ] Documentation is complete
- [ ] At least 1 success story included
- [ ] CHANGELOG.md follows semantic versioning
- [ ] No sensitive data in examples
- [ ] Installation script works
```

### 3. Review Process

Your PR will be reviewed for:

1. **Functionality**: Does the agent work as described?
2. **Documentation**: Is it well-documented?
3. **Quality**: Does it follow our standards?
4. **Value**: Does it save meaningful time?

**Expected timeline**: 2-3 business days for initial review

---

## Code Review Criteria

### What Reviewers Look For

#### 1. Agent Configuration (High Priority)
- [ ] Valid YAML frontmatter
- [ ] Appropriate tool selection
- [ ] Clear, concise description
- [ ] Correct naming convention (kebab-case)

#### 2. Agent Instructions (High Priority)
- [ ] Systematic workflow with clear phases
- [ ] Common patterns documented with solutions
- [ ] Tool usage guidelines complete
- [ ] Success criteria clearly defined
- [ ] Best practices included

#### 3. Documentation (High Priority)
- [ ] README.md complete and clear
- [ ] Installation instructions accurate
- [ ] Usage examples helpful
- [ ] Success stories with metrics

#### 4. Success Stories (Medium Priority)
- [ ] Real project examples
- [ ] Before/after metrics
- [ ] Time saved quantified
- [ ] Detailed workflow documented

#### 5. Code Quality (Medium Priority)
- [ ] No typos or grammatical errors
- [ ] Consistent formatting
- [ ] Markdown rendered correctly
- [ ] Links work properly

#### 6. Testing (High Priority)
- [ ] Agent tested in real scenario
- [ ] Installation script verified
- [ ] Examples reproducible

### Common Review Feedback

**"Add more common patterns"**
→ Document at least 5 problem-solution patterns

**"Quantify time savings"**
→ Add specific metrics (hours/month saved)

**"Include success story"**
→ Add at least 1 real project example with before/after

**"Improve workflow clarity"**
→ Break down agent process into clear phases

---

## Success Story Guidelines

### Structure

```markdown
# [Agent Name] Success Story: [Project Name]

## Project Context

**Project**: [Name]
**Date**: YYYY-MM-DD
**Team Size**: X developers
**Technology Stack**: [Stack]

## Challenge

[What problem needed solving]

## Initial State

- **Metric 1**: [Value]
- **Metric 2**: [Value]
- **Time Spent Manually**: ~XX hours

## Agent Workflow

### Phase 1: [Name]
[What agent did]

### Phase 2: [Name]
[What agent did]

### Phase 3: [Name]
[What agent did]

## Changes Applied

1. **[Change Type]**: [Description]
   - File: `path/to/file.ts`
   - Lines: X-Y
   - Before: `[code]`
   - After: `[code]`

2. **[Change Type]**: [Description]
   [Details]

## Final State

- **Metric 1**: [New value] (improvement)
- **Metric 2**: [New value] (improvement)
- **Time Saved**: ~XX hours

## Key Learnings

- [Learning 1]
- [Learning 2]
- [Learning 3]

## Reusability

This pattern can be applied to:
- [Use case 1]
- [Use case 2]
- [Use case 3]
```

### Metrics to Include

**Time Savings**:
- Hours saved on initial task
- Projected monthly savings
- Yearly savings estimate

**Quality Improvements**:
- Pass rate changes (e.g., 75% → 100%)
- Bug reduction
- Coverage improvements

**Productivity Gains**:
- Faster delivery times
- Reduced manual work
- Increased automation

---

## Improving Existing Agents

### Bug Fixes

```bash
# Create branch
git checkout -b fix/agent-name-issue

# Make fix
vim agents/<category>/<agent-name>/agent.md

# Update CHANGELOG
vim agents/<category>/<agent-name>/CHANGELOG.md

# Commit
git commit -m "Fix [issue] in [agent-name] agent"

# Submit PR
git push origin fix/agent-name-issue
```

### Feature Additions

```bash
# Create branch
git checkout -b feature/agent-name-new-capability

# Add feature
vim agents/<category>/<agent-name>/agent.md

# Update version in CHANGELOG
vim agents/<category>/<agent-name>/CHANGELOG.md

# Commit
git commit -m "Add [capability] to [agent-name] agent"

# Submit PR
git push origin feature/agent-name-new-capability
```

### Documentation Updates

```bash
# Create branch
git checkout -b docs/agent-name-improvements

# Update docs
vim agents/<category>/<agent-name>/README.md

# Commit
git commit -m "Improve [agent-name] documentation"

# Submit PR
git push origin docs/agent-name-improvements
```

---

## Getting Help

### Before Asking

1. Review existing agents as examples
2. Check templates for guidance
3. Read this contributing guide thoroughly

### Where to Ask

- **Slack**: `#claude-agents` channel (fastest response)
- **GitHub Issues**: For feature requests or bugs
- **Email**: claude-agents@atc.com (for sensitive questions)

---

## Recognition

### Contributors Hall of Fame

Contributors will be recognized in:
- Agent README.md author section
- Main README.md acknowledgments
- Monthly team newsletter
- Annual ATC awards

### Impact Tracking

Your contributions are tracked by:
- Agents created
- Time saved (team-wide)
- Success stories documented
- PR reviews completed

---

## Versioning

We use [Semantic Versioning](https://semver.org/):

- **Major (X.0.0)**: Breaking changes, incompatible updates
- **Minor (1.X.0)**: New features, backward compatible
- **Patch (1.0.X)**: Bug fixes, backward compatible

### CHANGELOG Format

```markdown
## [X.Y.Z] - YYYY-MM-DD

### Added
- New features

### Changed
- Changes to existing features

### Deprecated
- Features marked for removal

### Removed
- Removed features

### Fixed
- Bug fixes

### Security
- Security improvements
```

---

## Code of Conduct

### Our Standards

- **Respectful**: Be kind and respectful to all contributors
- **Collaborative**: Work together to improve agents
- **Constructive**: Provide helpful feedback
- **Inclusive**: Welcome contributions from all team members

### Unacceptable Behavior

- Harassment or discrimination
- Disrespectful comments
- Personal attacks
- Publishing private information

**Report issues to**: conduct@atc.com

---

## FAQ

### Q: How long does PR review take?
**A**: 2-3 business days for initial review, 1 week for merge

### Q: Can I contribute to multiple categories?
**A**: Yes! Contribute to as many categories as you'd like

### Q: What if my agent doesn't save significant time?
**A**: Even small improvements add up. Document actual savings honestly.

### Q: Can I contribute agents from personal projects?
**A**: Yes, if they're useful for the team and properly documented

### Q: How do I update an agent I created?
**A**: Create a PR with your changes and update the CHANGELOG

---

## Next Steps

1. **Read Examples**: Review `agents/testing/e2e-tester/` thoroughly
2. **Choose Category**: Decide which SDLC phase your agent covers
3. **Use Templates**: Copy and customize templates
4. **Test Thoroughly**: Validate in real projects
5. **Submit PR**: Follow the submission process
6. **Celebrate**: Share your contribution in `#claude-agents`!

---

**Thank you for contributing to Claude Agents SDLC!** 🎉

Your contributions help the entire ATC team work more efficiently and deliver higher quality software faster.

[← Back to README](README.md) | [Installation Guide →](INSTALLATION.md) | [Best Practices →](docs/BEST-PRACTICES.md)
