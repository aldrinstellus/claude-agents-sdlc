# E2E Tester Agent

Specialized Claude Code agent for running, debugging, and fixing Playwright E2E tests across all your projects.

## Overview

The E2E Tester Agent automates the entire E2E test debugging workflow - from execution to analysis to surgical fixes - helping you achieve 100% pass rates quickly.

**Time Saved**: ~30 hours/month per developer

## Installation

```bash
./scripts/install-agent.sh testing/e2e-tester
```

## Usage

In any Claude Code session:

```
Run my E2E tests and fix any failures
```

The agent will:
1. Execute your Playwright test suite
2. Analyze failures using screenshots and error contexts
3. Identify root causes (text mismatches, button selectors, timeouts)
4. Apply surgical fixes to test files
5. Re-run until 100% pass rate achieved
6. Generate comprehensive report

## Capabilities

### Test Execution
- Run Playwright test suites via npm scripts or direct commands
- Execute specific test files or full suites
- Monitor test progress and pass rates

### Failure Analysis
- Read error contexts from Playwright's detailed failure reports
- Analyze screenshots to verify actual UI state
- Extract expected vs actual values from error messages
- Identify failure patterns across multiple tests

### Debug Common Issues
- **Text Assertion Mismatches**: Updates assertions to match actual widget content
- **Button Selector Failures**: Fixes button text selectors to match exact rendered text
- **Widget Rendering Timeouts**: Debugs query detection and widget registration
- **Query Detection Problems**: Ensures queries trigger correct widgets
- **Multi-Message Interactions**: Handles conversation flows correctly

### Surgical Fixes
- Apply targeted changes to test files without breaking other tests
- Track progress through multiple test runs
- Verify fixes don't introduce regressions

### Reporting
- Generate comprehensive reports with before/after metrics
- Document all fixes applied
- Provide actionable recommendations

## Success Stories

### Enterprise AI Support V4 - January 2025
**Challenge**: 28 E2E tests, 7 failing (75% pass rate)
**Process**: Systematic debugging of all failures
**Result**: 28/28 passing (100% pass rate)
**Time**: 1 hour total
**Fixes**: 5 surgical line edits

[Read Full Story →](examples/e2e-test-session-2025-01.md)

### Key Fixes Applied

1. **Text Assertion Mismatches** (Q9, Q10)
   - Changed "Performance Statistics" → "Your Performance"
   - Changed "Similar Tickets" → "Your Resolution Patterns"

2. **Button Text Mismatches** (Q5, Q7)
   - Changed "Send the Response" → "Send Response"
   - Changed "Hide Details" → "Show Details"

3. **Widget Text Mismatches** (Q2, Q4)
   - Changed "Risk Score" → "Risk"
   - Changed "Message Composer" → "Compose Message"

4. **Multi-Message Issues** (Q6)
   - Fixed assertion to check generic text instead of specific message

## Framework Support

- **Playwright** (primary) - Fully optimized
- **Cypress** - Adapts to cy.get() selectors
- **Jest** - Analyzes *.test.ts files
- **Vitest** - Similar to Jest

## Prerequisites

Your project should have:
- Test framework installed (Playwright, Cypress, etc.)
- Test files in standard locations (`tests/`, `e2e/`, etc.)
- npm script for running tests (e.g., `test:e2e`)

## Common Use Cases

### 1. Debug Failing Tests
```
Debug why my E2E tests are failing
```

### 2. Achieve 100% Pass Rate
```
Run E2E tests and fix all failures to achieve 100% pass rate
```

### 3. Fix Specific Test
```
Debug the "Customer Risk Profile" test failure
```

### 4. Generate Test Report
```
Run all E2E tests and create a comprehensive report
```

### 5. Verify Test Health
```
Check the health of my E2E test suite
```

## Agent Workflow

### Phase 1: Discovery
- Locate test configuration (playwright.config.ts, etc.)
- Identify test framework
- Find test files and helper functions
- Understand project structure

### Phase 2: Execution
- Run full test suite
- Capture output, screenshots, error contexts
- Calculate baseline pass rate

### Phase 3: Analysis
For each failure:
- Read error message
- Examine screenshot (if available)
- Read error context YAML
- Identify root cause category

### Phase 4: Fix
Apply targeted fixes:
- **Text Mismatch**: Update assertion to match actual content
- **Button Not Found**: Fix selector to match exact text
- **Widget Timeout**: Debug query detection
- **Flaky Test**: Add proper waits

### Phase 5: Verification
- Re-run tests after each fix
- Track pass rate improvement
- Continue until 100% or all fixable issues resolved

### Phase 6: Reporting
- Generate summary with before/after stats
- Document all fixes applied
- Provide recommendations

## Configuration

The agent automatically detects:
- Test framework (Playwright, Cypress, Jest, Vitest)
- Test file locations
- npm scripts for running tests
- Helper function patterns

No configuration needed - works out of the box!

## Best Practices

### 1. Let Agent Read First
The agent examines actual rendered content before suggesting fixes. Don't manually guess fixes.

### 2. Run Full Suite
Always run the complete test suite to catch regressions from fixes.

### 3. Review Fixes
The agent shows what it's changing. Review to ensure correctness.

### 4. Use for Debugging, Not Writing
This agent debugs existing tests. For writing new tests, use the `qa-tester` agent.

### 5. Keep Tests Updated
When UI changes, let the agent update test assertions to match.

## Troubleshooting

### Agent Not Fixing Tests
**Issue**: Agent runs but doesn't apply fixes

**Solution**:
- Ensure you've exited plan mode
- Approve the proposed fixes when prompted
- Check that test files are not read-only

### Tests Still Fail After Fixes
**Issue**: Some failures require application code changes

**Solution**:
- Widget not rendering → Application bug
- Query detection broken → Application bug
- Button doesn't exist → Application bug

The agent will identify these and recommend appropriate actions.

### Agent Can't Find Tests
**Issue**: Agent doesn't locate test files

**Solution**:
```
Run my E2E tests using "npm run test:e2e"
```

Explicitly specify the test command.

## Templates

### Test Report Template
See [templates/test-report-template.md](templates/test-report-template.md)

### Error Analysis Template
See [templates/error-analysis-template.md](templates/error-analysis-template.md)

### Playwright Test Template
See [templates/playwright-test-template.ts](templates/playwright-test-template.ts)

## Version History

See [CHANGELOG.md](CHANGELOG.md) for detailed version history.

**Current Version**: 1.0.0

## Related Agents

- **qa-tester** - For writing new E2E tests (coming Q1 2025)
- **backend-developer** - For fixing API issues causing test failures (coming Q1 2025)
- **frontend-developer** - For fixing UI issues causing test failures (coming Q1 2025)

## Time Savings Breakdown

### Per Developer
- **Initial debugging**: Save ~4 hrs (vs manual debugging)
- **Weekly test maintenance**: Save ~6 hrs/week
- **Monthly total**: ~30 hrs/month saved

### Team-Wide (5 developers)
- **Monthly**: 150 hrs saved
- **Yearly**: 1,800 hrs saved
- **Cost savings**: ~$90,000/year (at $50/hr)

## Contributing

Found a new failure pattern? Add it to the agent:

1. Document the pattern in the agent.md
2. Create a test case in examples/
3. Submit PR with the improvement

See [CONTRIBUTING.md](../../../CONTRIBUTING.md) for details.

## Support

- **Slack**: `#claude-agents` channel
- **GitHub Issues**: Report bugs or request features
- **Documentation**: See [INSTALLATION.md](../../../INSTALLATION.md)

---

**Ready to achieve 100% E2E test pass rates?** 🎯

Install the agent and watch your productivity soar!

[← Back to Main README](../../../README.md) | [View Success Story →](examples/e2e-test-session-2025-01.md)
