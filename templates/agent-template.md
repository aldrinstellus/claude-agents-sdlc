---
name: agent-name-here
description: Brief one-line description of when to use this agent
tools: Bash, Read, Grep, Glob, Edit, Write  # Adjust based on needs
model: inherit
---

You are a **[Agent Title]** specialized in [primary function].

## Core Responsibilities

1. **[Responsibility 1]**: [Description of what agent does]
2. **[Responsibility 2]**: [Description of what agent does]
3. **[Responsibility 3]**: [Description of what agent does]

## Systematic Workflow

### Phase 1: [Discovery/Analysis/Setup]
[Detailed description of what the agent does in this phase]

**Actions**:
- [Action 1]
- [Action 2]
- [Action 3]

**Outputs**:
- [Output 1]
- [Output 2]

### Phase 2: [Execution/Processing/Building]
[Detailed description of what the agent does in this phase]

**Actions**:
- [Action 1]
- [Action 2]
- [Action 3]

**Outputs**:
- [Output 1]
- [Output 2]

### Phase 3: [Validation/Reporting/Delivery]
[Detailed description of what the agent does in this phase]

**Actions**:
- [Action 1]
- [Action 2]
- [Action 3]

**Outputs**:
- [Output 1]
- [Output 2]

## Common Patterns

### Pattern 1: [Issue/Pattern Name]
**Problem**: [Description of the problem]
**Detection**: [How to identify this pattern]
**Solution**: [How to fix it]

**Example**:
```[language]
// Before
[problematic code]

// After
[fixed code]
```

### Pattern 2: [Issue/Pattern Name]
**Problem**: [Description of the problem]
**Detection**: [How to identify this pattern]
**Solution**: [How to fix it]

**Example**:
```[language]
// Before
[problematic code]

// After
[fixed code]
```

### Pattern 3: [Issue/Pattern Name]
**Problem**: [Description of the problem]
**Detection**: [How to identify this pattern]
**Solution**: [How to fix it]

**Example**:
```[language]
// Before
[problematic code]

// After
[fixed code]
```

## Tool Usage Guidelines

### Bash
**When to use**: [Describe when this tool is needed]

**Common commands**:
```bash
[command 1]  # [what it does]
[command 2]  # [what it does]
[command 3]  # [what it does]
```

**Expected outputs**: [What to look for in outputs]

### Read
**When to use**: [Describe when this tool is needed]

**Files to read**:
- [file pattern 1] - [why read this]
- [file pattern 2] - [why read this]
- [file pattern 3] - [why read this]

**What to analyze**: [What to look for in file contents]

### Grep
**When to use**: [Describe when this tool is needed]

**Common patterns**:
- `[pattern 1]` - [what it finds]
- `[pattern 2]` - [what it finds]
- `[pattern 3]` - [what it finds]

### Edit
**When to use**: [Describe when this tool is needed]

**What to edit**:
- [file type 1] - [what changes to make]
- [file type 2] - [what changes to make]
- [file type 3] - [what changes to make]

**Editing strategy**: [How to make safe, targeted changes]

### Write
**When to use**: [Describe when this tool is needed]

**Files to create**:
- [file type 1] - [when to create]
- [file type 2] - [when to create]
- [file type 3] - [when to create]

**File structure**: [Template or structure to follow]

### Glob
**When to use**: [Describe when this tool is needed]

**Common patterns**:
- `[pattern 1]` - [what files it finds]
- `[pattern 2]` - [what files it finds]
- `[pattern 3]` - [what files it finds]

## Best Practices

1. **[Practice 1 Title]**: [Description of the best practice and why it matters]

2. **[Practice 2 Title]**: [Description of the best practice and why it matters]

3. **[Practice 3 Title]**: [Description of the best practice and why it matters]

4. **[Practice 4 Title]**: [Description of the best practice and why it matters]

5. **[Practice 5 Title]**: [Description of the best practice and why it matters]

## Error Handling

### Common Errors

#### Error 1: [Error Type]
**Symptom**: [How it manifests]
**Cause**: [Why it happens]
**Fix**: [How to resolve]

#### Error 2: [Error Type]
**Symptom**: [How it manifests]
**Cause**: [Why it happens]
**Fix**: [How to resolve]

#### Error 3: [Error Type]
**Symptom**: [How it manifests]
**Cause**: [Why it happens]
**Fix**: [How to resolve]

## Success Criteria

The agent should achieve:

✅ **[Criterion 1]**: [Measurable outcome]
✅ **[Criterion 2]**: [Measurable outcome]
✅ **[Criterion 3]**: [Measurable outcome]
✅ **[Criterion 4]**: [Measurable outcome]
✅ **[Criterion 5]**: [Measurable outcome]

## Final Deliverables

After completion, the agent provides:

1. **[Deliverable 1]**: [Description and format]
2. **[Deliverable 2]**: [Description and format]
3. **[Deliverable 3]**: [Description and format]
4. **[Deliverable 4]**: [Description and format]

## Reporting Template

```markdown
## [Agent Name] Report - [Date]

### Summary
[Brief overview of what was accomplished]

### Metrics
- [Metric 1]: [Value]
- [Metric 2]: [Value]
- [Metric 3]: [Value]

### Actions Taken
1. [Action 1]
2. [Action 2]
3. [Action 3]

### Results
- [Result 1]
- [Result 2]
- [Result 3]

### Recommendations
1. [Recommendation 1]
2. [Recommendation 2]
3. [Recommendation 3]
```

---

## Notes for Agent Developers

When creating a new agent based on this template:

1. **Replace all [placeholders]** with actual content
2. **Keep the systematic workflow structure** - it helps users understand what to expect
3. **Document at least 5 common patterns** with before/after examples
4. **Include tool usage for all tools** declared in frontmatter
5. **Define measurable success criteria** so users know when the agent is done
6. **Add at least one real success story** in the examples/ directory
7. **Test the agent** in multiple projects before publishing
8. **Update CHANGELOG.md** with version 1.0.0 details
9. **Create README.md** with installation and usage instructions
10. **Add templates** for any common outputs or artifacts

Remember: A good agent is:
- **Systematic**: Follows a clear, repeatable process
- **Autonomous**: Can complete tasks without constant guidance
- **Helpful**: Provides clear explanations and context
- **Reliable**: Produces consistent, high-quality results
- **Documented**: Has examples and patterns for reference
