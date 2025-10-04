# E2E Test Error Analysis Template

Use this template to systematically analyze and document E2E test failures.

---

## Test Failure Summary

**Test File**: `path/to/test.spec.ts`
**Test Name**: [Full test name]
**Failure Date**: YYYY-MM-DD
**Test Framework**: Playwright | Cypress | Jest | Vitest
**Pass Rate Before**: X/Y (Z%)

---

## Error Details

### Error Message
```
[Paste full error message here]
```

### Expected vs Actual

| Aspect | Expected | Actual |
|--------|----------|--------|
| Text | `[Expected text]` | `[Actual text]` |
| Element | `[Expected element]` | `[Actual element]` |
| State | `[Expected state]` | `[Actual state]` |
| Count | `[Expected count]` | `[Actual count]` |

### Screenshot Analysis

**Screenshot Location**: `path/to/screenshot.png`

**Visual Observations**:
- [ ] Element is visible
- [ ] Element is in correct location
- [ ] Element has correct styling
- [ ] Element contains expected content
- [ ] Other elements are rendered correctly

**Key Findings**:
1. [Finding 1]
2. [Finding 2]
3. [Finding 3]

### Error Context (YAML)

```yaml
# Paste relevant error context YAML here
# This typically includes:
# - Locator used
# - Expected string/state
# - Received string/state
# - Stack trace
# - Call log
```

---

## Root Cause Analysis

### Category
- [ ] Text Assertion Mismatch
- [ ] Button Selector Error
- [ ] Widget Timeout
- [ ] Query Detection Problem
- [ ] Multi-Message Interaction Issue
- [ ] Element Not Found
- [ ] Timing/Race Condition
- [ ] API Response Issue
- [ ] State Management Problem
- [ ] Other: [Specify]

### Detailed Analysis

**Why did this fail?**
[Explanation of root cause]

**Is this a test bug or application bug?**
- [ ] Test bug (assertion wrong)
- [ ] Application bug (behavior wrong)
- [ ] Both

**Related Issues**:
- Similar failures in other tests: [List]
- Related tickets: [Link]

---

## Fix Strategy

### Approach
- [ ] Update assertion to match actual behavior
- [ ] Fix selector to find correct element
- [ ] Add proper waiting strategy
- [ ] Update test logic
- [ ] Fix application code
- [ ] Other: [Specify]

### Proposed Fix

**File**: `path/to/file`
**Line**: X

**Before**:
```typescript
// Current code that's failing
```

**After**:
```typescript
// Proposed fix
```

**Rationale**:
[Why this fix is appropriate]

### Alternative Approaches Considered

1. **Approach 1**: [Description]
   - Pros: [List]
   - Cons: [List]
   - Not chosen because: [Reason]

2. **Approach 2**: [Description]
   - Pros: [List]
   - Cons: [List]
   - Not chosen because: [Reason]

---

## Fix Implementation

### Changes Made

**Files Modified**:
1. `path/to/file1` (line X)
2. `path/to/file2` (line Y)

**Detailed Changes**:

#### File 1: `path/to/file1`
```diff
- Old line (removed)
+ New line (added)
```

**Explanation**: [Why this change]

#### File 2: `path/to/file2`
```diff
- Old line (removed)
+ New line (added)
```

**Explanation**: [Why this change]

---

## Verification

### Test Results After Fix

```
[Paste test output after fix]
```

**Pass Rate After**: X/Y (Z%)
**Improvement**: +N tests passing

### Regression Check

- [ ] All other tests still passing
- [ ] No new failures introduced
- [ ] Related tests verified

**Regression Test Results**:
```
[Paste relevant test output]
```

---

## Prevention

### How to Prevent This Failure in Future

1. **Improved Test Design**:
   - [Recommendation 1]
   - [Recommendation 2]

2. **Better Selectors**:
   - Use `data-testid` attributes
   - Prefer semantic selectors (role, label)
   - Avoid CSS class selectors

3. **Robust Assertions**:
   - Use partial text matches instead of exact
   - Add explicit waits where needed
   - Include helpful error messages

4. **Documentation**:
   - Document expected behavior
   - Note any UI quirks
   - Keep test comments updated

### Pattern for Future Reference

**Pattern Name**: [Descriptive name]

**Problem**: [General description]

**Detection**: [How to identify this pattern]

**Solution**: [How to fix]

**Example**:
```typescript
// Example code demonstrating the pattern
```

---

## Lessons Learned

### What Worked Well
1. [Success 1]
2. [Success 2]

### What Could Be Improved
1. [Improvement 1]
2. [Improvement 2]

### Recommendations for Team
1. [Recommendation 1]
2. [Recommendation 2]

---

## Time Tracking

| Phase | Time Spent | Notes |
|-------|-----------|-------|
| Error Analysis | X minutes | [Notes] |
| Root Cause Identification | X minutes | [Notes] |
| Fix Implementation | X minutes | [Notes] |
| Verification | X minutes | [Notes] |
| Documentation | X minutes | [Notes] |
| **Total** | **X minutes** | |

**Estimated Manual Time**: X hours
**Time Saved**: X hours (Y% faster)

---

## Related Documentation

- Test file: [Link]
- Component under test: [Link]
- Application code: [Link]
- Issue tracker: [Link]
- Previous similar failures: [Links]

---

## Sign-off

**Analyzed By**: [Name]
**Date**: YYYY-MM-DD
**Reviewed By**: [Name] (optional)
**Status**:
- [ ] Fixed and verified
- [ ] Needs application code fix
- [ ] Needs further investigation
- [ ] Documented for future reference

---

## Notes

[Any additional notes, observations, or context]

---

**This analysis can be added to the agent's knowledge base by:**
1. Saving to `agents/testing/e2e-tester/examples/`
2. Updating agent.md with the new pattern
3. Submitting PR for team benefit
