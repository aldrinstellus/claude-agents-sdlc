# Agent Development Best Practices

Guidelines for creating high-quality, reusable Claude Code agents.

---

## Core Principles

### 1. Systematic Workflow
Every agent should follow a clear, repeatable process with distinct phases:
- **Phase 1: Discovery** - Understand context, find files
- **Phase 2: Analysis/Execution** - Process and act
- **Phase 3: Reporting** - Summarize results

### 2. Autonomous Operation
Agents should complete tasks without constant user guidance:
- Make informed decisions based on context
- Handle common errors gracefully
- Know when to ask for human input

### 3. Clear Communication
Provide context and explanations:
- Explain what you're doing and why
- Show progress through phases
- Summarize results with metrics

---

## YAML Frontmatter

### Required Fields
```yaml
---
name: agent-name  # kebab-case, matches directory name
description: One-line description (< 100 chars)
tools: Bash, Read, Edit  # Only tools actually used
model: inherit  # Use default Claude model
---
```

### Field Guidelines

**name**:
- Use kebab-case (e.g., `e2e-tester`, `backend-developer`)
- Match the directory name exactly
- No spaces or special characters

**description**:
- One line, under 100 characters
- Describe WHEN to use the agent, not just WHAT it does
- Start with verb or "Specialized agent for..."

**tools**:
- Only list tools the agent actually uses
- Common: `Bash, Read, Edit, Grep, Glob`
- Advanced: `Write, WebFetch, Task, TodoWrite`

---

## Agent Structure

### Recommended Sections

1. **Introduction** (who/what/why)
2. **Core Responsibilities** (3-5 bullet points)
3. **Systematic Workflow** (3-6 phases)
4. **Common Patterns** (5+ problem-solution pairs)
5. **Tool Usage Guidelines** (for each tool)
6. **Best Practices** (5+ tips)
7. **Success Criteria** (measurable outcomes)

### Systematic Workflow Template

```markdown
## Systematic Workflow

### Phase 1: [Name]
[Description]

**Actions**:
- [Specific action 1]
- [Specific action 2]

### Phase 2: [Name]
[Description]

**Actions**:
- [Specific action 1]
- [Specific action 2]

### Phase 3: [Name]
[Description]

**Actions**:
- [Specific action 1]
- [Specific action 2]
```

---

## Common Patterns

### Pattern Documentation Format

```markdown
### Pattern X: [Name]
**Problem**: [What goes wrong]
**Detection**: [How to identify]
**Solution**: [How to fix]

**Example**:
```[language]
// Before
[problematic code]

// After
[fixed code]
```
```

### Minimum Patterns
- Document at least 5 common patterns
- Include before/after code examples
- Explain WHY the fix works

---

## Tool Usage

### Bash
**Best for**: Running commands, executing tests, system operations

**Guidelines**:
- Always explain what command does before running
- Capture output for analysis
- Handle errors gracefully

### Read
**Best for**: Reading file contents, analyzing code

**Guidelines**:
- Read files before editing them (required)
- Use for understanding context
- Analyze content systematically

### Edit
**Best for**: Surgical code changes

**Guidelines**:
- Always read file first
- Make targeted, minimal changes
- Preserve indentation and formatting
- Explain why each change is made

### Grep
**Best for**: Searching for patterns in code

**Guidelines**:
- Use for finding specific code patterns
- Combine with context (-A, -B, -C flags)
- Consider case sensitivity

### Glob
**Best for**: Finding files by pattern

**Guidelines**:
- Use when you need to find files
- Prefer specific patterns over wildcards
- Combine with Read for content analysis

---

## Success Criteria

Every agent should define measurable success criteria:

```markdown
## Success Criteria

✅ [Specific outcome 1]
✅ [Specific outcome 2]
✅ [Specific outcome 3]
```

### Examples
- ✅ Achieve 100% test pass rate
- ✅ Generate API with < 10 lines per endpoint
- ✅ Reduce deployment time by 50%

---

## Documentation Requirements

### README.md
Must include:
- Installation instructions
- Quick start example
- Capabilities list
- Success story with metrics
- Troubleshooting section

### CHANGELOG.md
Must include:
- Semantic versioning (X.Y.Z)
- What was added/changed/fixed
- Framework support
- Known limitations

### Examples
Must include:
- At least 1 detailed success story
- Real project context
- Before/after metrics
- Time savings calculation

---

## Quality Checklist

Before submitting an agent:

- [ ] Valid YAML frontmatter
- [ ] Systematic workflow (3+ phases)
- [ ] 5+ common patterns documented
- [ ] Tool usage for all declared tools
- [ ] Clear success criteria
- [ ] At least 1 success story
- [ ] README.md complete
- [ ] CHANGELOG.md with v1.0.0
- [ ] Tested in real project
- [ ] No sensitive data in examples

---

## Time Savings

### Calculate Impact
```
Manual time - Agent time = Time saved
Time saved × Frequency = Monthly savings
Monthly savings × $50/hr = Cost savings
```

### Document in README
```markdown
**Time Saved**: ~X hours/month per developer

### Per Developer
- [Task 1]: Save ~X hrs
- [Task 2]: Save ~Y hrs/week
- **Monthly total**: ~XX hrs/month saved

### Team-Wide (5 developers)
- **Monthly**: XXX hrs saved
- **Yearly**: X,XXX hrs saved
- **Cost savings**: ~$XX,XXX/year
```

---

## Testing Your Agent

### Local Testing
1. Copy to `~/.claude/agents/`
2. Open Claude Code session
3. Test with: "Use the [agent-name] agent to [task]"
4. Verify it works end-to-end

### Validation
```bash
# Validate YAML
./scripts/validate-agents.sh

# Test installation
./scripts/install-agent.sh [category]/[agent-name]

# Verify
ls ~/.claude/agents/[agent-name].md
```

---

## Common Pitfalls

### ❌ Avoid
- Vague descriptions
- Tools listed but not used
- No examples or success stories
- Manual steps without automation
- No error handling
- Unclear success criteria

### ✅ Do
- Specific, actionable descriptions
- Only necessary tools
- Multiple real-world examples
- Full automation where possible
- Graceful error handling
- Measurable outcomes

---

## Version Management

### Semantic Versioning
- **Major (X.0.0)**: Breaking changes
- **Minor (1.X.0)**: New features
- **Patch (1.0.X)**: Bug fixes

### CHANGELOG Format
```markdown
## [1.0.0] - YYYY-MM-DD

### Added
- Initial release
- [Feature 1]
- [Feature 2]

### Frameworks Supported
- [Framework 1] (primary)
- [Framework 2] (adapts)
```

---

## Performance Guidelines

### Speed
- Minimize file reads
- Batch similar operations
- Use Grep instead of multiple Reads
- Cache results when possible

### Resource Usage
- Don't read large files without reason
- Use Glob to find specific files first
- Limit Bash command outputs

---

## Error Handling

### Handle Gracefully
```markdown
### Common Errors

#### Error 1: [Type]
**Symptom**: [What user sees]
**Cause**: [Why it happens]
**Fix**: [How to resolve]
```

### Recovery Strategies
- Detect error conditions
- Provide clear error messages
- Suggest next steps
- Know when to escalate to user

---

## Agent Maintenance

### Regular Updates
- Monthly: Review for improvements
- Quarterly: Add new patterns
- Yearly: Major version updates

### User Feedback
- Monitor Slack channel
- Track GitHub issues
- Update based on real usage

---

## Multi-Agent Workflows

### Complementary Agents
Design agents to work together:
- Backend + Frontend Developer
- Unit + E2E Tester
- Docker + K8s + CI/CD

### Handoff Patterns
```markdown
## Related Agents

This agent works well with:
- **[Agent 1]** - [How they complement]
- **[Agent 2]** - [Integration pattern]
```

---

## Security & Privacy

### Data Handling
- Never log sensitive data
- Don't commit secrets
- Sanitize examples

### Access Control
- Respect file permissions
- Don't access unauthorized files
- Warn before destructive operations

---

## Accessibility

### Clear Language
- Use simple, direct language
- Define technical terms
- Provide examples

### Helpful Errors
- Explain what went wrong
- Suggest how to fix
- Link to documentation

---

## Contributing Improvements

### Small Improvements
- Fix typos: Direct PR
- Add pattern: PR with example
- Update docs: PR with reasoning

### Major Changes
- Discuss in GitHub Issues first
- Get feedback on approach
- Submit PR with full documentation

---

## Resources

### Templates
- [Agent Template](../templates/agent-template.md)
- [Example Template](../templates/example-template.md)
- [README Template](../templates/README-template.md)

### Examples
- [E2E Tester](../agents/testing/e2e-tester/) - Reference implementation

### Documentation
- [Contributing Guide](../CONTRIBUTING.md)
- [SDLC Coverage](SDLC-COVERAGE.md)
- [Troubleshooting](TROUBLESHOOTING.md)

---

**Remember**: A great agent saves time, is easy to use, and provides value immediately!

[← Back to README](../README.md) | [SDLC Coverage →](SDLC-COVERAGE.md) | [Troubleshooting →](TROUBLESHOOTING.md)
