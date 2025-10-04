import { test, expect, Page } from '@playwright/test';

/**
 * E2E Test Template for Playwright
 *
 * This template demonstrates best practices for writing E2E tests
 * that work well with the E2E Tester Agent.
 *
 * Key Principles:
 * 1. Use descriptive test names
 * 2. Include clear assertions with helpful error messages
 * 3. Use semantic selectors (data-testid preferred)
 * 4. Wait for elements to be visible before interacting
 * 5. Keep tests independent and isolated
 */

test.describe('[Feature Name] - [Component/Flow]', () => {
  // Test-level setup
  test.beforeEach(async ({ page }) => {
    // Navigate to page under test
    await page.goto('/your-page');

    // Wait for page to be fully loaded
    await page.waitForLoadState('networkidle');
  });

  test('[Test Case ID]: [Clear description of what is being tested]', async ({ page }) => {
    // Arrange: Set up test data and initial state
    // (Keep this section minimal if using beforeEach)

    // Act: Perform the action being tested
    await performUserAction(page);

    // Assert: Verify expected outcomes
    await verifyExpectedState(page);
  });

  test('[Test Case ID]: [Another test case]', async ({ page }) => {
    // Follow same structure: Arrange → Act → Assert
  });
});

// Helper Functions (improves reusability and maintainability)

/**
 * Helper to perform user action
 */
async function performUserAction(page: Page): Promise<void> {
  // Example: Click a button
  await page.getByRole('button', { name: 'Submit' }).click();

  // Example: Fill a form field
  await page.getByLabel('Email').fill('user@example.com');

  // Example: Select from dropdown
  await page.getByRole('combobox', { name: 'Country' }).selectOption('USA');
}

/**
 * Helper to verify expected state
 */
async function verifyExpectedState(page: Page): Promise<void> {
  // Example: Check for success message
  await expect(page.getByText('Success!')).toBeVisible();

  // Example: Verify element contains text
  await expect(page.getByTestId('result')).toContainText('Expected Result');

  // Example: Check element count
  await expect(page.getByRole('listitem')).toHaveCount(5);
}

// ============================================================================
// BEST PRACTICES FOR E2E TESTER AGENT COMPATIBILITY
// ============================================================================

/**
 * 1. TEXT ASSERTIONS
 *
 * ❌ Bad: Exact match that might break with minor changes
 * await expect(page.locator('.message')).toHaveText('Welcome to our application!');
 *
 * ✅ Good: Partial match that's more resilient
 * await expect(page.locator('.message')).toContainText('Welcome');
 */

/**
 * 2. BUTTON SELECTORS
 *
 * ❌ Bad: CSS selectors that are fragile
 * await page.click('.btn-primary.submit-button');
 *
 * ✅ Good: Semantic selectors with exact text
 * await page.getByRole('button', { name: 'Submit' }).click();
 *
 * ✅ Better: data-testid for critical elements
 * await page.getByTestId('submit-button').click();
 */

/**
 * 3. WAITING STRATEGIES
 *
 * ❌ Bad: Arbitrary timeouts
 * await page.waitForTimeout(3000);
 *
 * ✅ Good: Wait for specific conditions
 * await page.waitForSelector('[data-testid="results"]', { state: 'visible' });
 *
 * ✅ Better: Use built-in auto-waiting
 * await expect(page.getByTestId('results')).toBeVisible();
 */

/**
 * 4. ERROR HANDLING
 *
 * ✅ Good: Provide context in assertions
 * await expect(page.getByTestId('status'),
 *   'Status should show "Active" after successful activation'
 * ).toContainText('Active');
 */

/**
 * 5. TEST ISOLATION
 *
 * ✅ Each test should be able to run independently
 * - Use beforeEach to set up fresh state
 * - Don't rely on other tests running first
 * - Clean up state in afterEach if needed
 */

// ============================================================================
// COMMON PATTERNS FOR SPECIFIC SCENARIOS
// ============================================================================

/**
 * PATTERN: Testing Widget Rendering (for AI assistants with widgets)
 */
test.describe('Widget Rendering Tests', () => {
  test('should render widget with expected content', async ({ page }) => {
    // Send query that triggers widget
    await page.getByPlaceholder('Ask me anything').fill('Show me the dashboard');
    await page.getByRole('button', { name: 'Send' }).click();

    // Wait for widget to render
    await expect(page.getByTestId('widget-container')).toBeVisible();

    // Verify widget content
    await expect(page.getByTestId('widget-container')).toContainText('Dashboard');

    // Verify specific widget elements
    await expect(page.getByTestId('widget-title')).toContainText('Performance');
  });
});

/**
 * PATTERN: Testing Form Submission
 */
test.describe('Form Submission Tests', () => {
  test('should submit form and show success message', async ({ page }) => {
    // Fill form
    await page.getByLabel('Name').fill('John Doe');
    await page.getByLabel('Email').fill('john@example.com');

    // Submit
    await page.getByRole('button', { name: 'Submit' }).click();

    // Verify success
    await expect(page.getByText('Form submitted successfully')).toBeVisible();
  });
});

/**
 * PATTERN: Testing Navigation Flows
 */
test.describe('Navigation Flow Tests', () => {
  test('should navigate through multi-step process', async ({ page }) => {
    // Step 1
    await page.getByRole('button', { name: 'Get Started' }).click();
    await expect(page).toHaveURL(/.*\/step-1/);

    // Step 2
    await page.getByRole('button', { name: 'Continue' }).click();
    await expect(page).toHaveURL(/.*\/step-2/);

    // Step 3
    await page.getByRole('button', { name: 'Finish' }).click();
    await expect(page).toHaveURL(/.*\/complete/);
  });
});

/**
 * PATTERN: Testing Error States
 */
test.describe('Error Handling Tests', () => {
  test('should show error message on validation failure', async ({ page }) => {
    // Submit without required field
    await page.getByRole('button', { name: 'Submit' }).click();

    // Verify error message
    await expect(page.getByText('Email is required')).toBeVisible();

    // Verify form is still on page
    await expect(page.getByLabel('Email')).toBeVisible();
  });
});

/**
 * PATTERN: Testing API-Dependent Features
 */
test.describe('API Integration Tests', () => {
  test('should load data from API', async ({ page }) => {
    // Wait for API call to complete
    await page.waitForResponse(response =>
      response.url().includes('/api/data') && response.status() === 200
    );

    // Verify data is displayed
    await expect(page.getByTestId('data-table')).toBeVisible();
    await expect(page.getByRole('row')).toHaveCount(10);
  });
});

// ============================================================================
// DEBUGGING TIPS FOR WHEN TESTS FAIL
// ============================================================================

/**
 * When a test fails, the E2E Tester Agent will:
 *
 * 1. Read the error message and extract:
 *    - Expected value
 *    - Actual value
 *    - Locator used
 *
 * 2. Examine the screenshot to see:
 *    - What was actually rendered
 *    - Visual state at failure
 *
 * 3. Read the error context YAML to get:
 *    - Full page content
 *    - Element states
 *    - Accessibility tree
 *
 * 4. Apply the most appropriate fix:
 *    - Update assertion to match reality
 *    - Fix selector to find correct element
 *    - Add proper waiting strategy
 *    - Adjust test logic
 *
 * To help the agent:
 * - Use descriptive test names
 * - Include helpful assertion messages
 * - Use semantic selectors when possible
 * - Keep tests simple and focused
 */

export {};
