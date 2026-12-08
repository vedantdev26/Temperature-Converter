// Playwright test scripts for Temperature Converter
// Status: NOT RUN (scripts only)
// Constraints: do not add dependencies or modify app code/config in this change.
//
// These tests intentionally use flexible selectors because the app UI may evolve.
// When implementation lands, prefer stable selectors (data-testid) if added.

const { test, expect } = require('@playwright/test');

const BASE_URL = process.env.BASE_URL || 'http://localhost:5500';

function appUrl() {
  // For static hosting, index.html is usually default. Keep explicit for clarity.
  return `${BASE_URL}`;
}

test.describe('Temperature Converter (COD-2, COD-10..COD-13)', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto(appUrl());
  });

  test('COD-2: shows inline error for empty input', async ({ page }) => {
    // Try to locate an input that looks like temperature input
    const input = page.getByRole('textbox').first();
    await input.fill('');

    // Try to locate a convert button
    const convertBtn = page.getByRole('button', { name: /convert/i }).first();
    await convertBtn.click();

    // Expect some error text (implementation-dependent)
    await expect(page.getByText(/please enter/i)).toBeVisible();
  });

  test('COD-10: converts 100 C to 212 F (format tolerant)', async ({ page }) => {
    const input = page.getByRole('textbox').first();
    await input.fill('100');

    // From/To selectors: attempt select elements first
    const selects = page.locator('select');
    const selectCount = await selects.count();

    if (selectCount >= 2) {
      await selects.nth(0).selectOption({ label: /celsius/i });
      await selects.nth(1).selectOption({ label: /fahrenheit/i });
    } else {
      // Fallback: radio buttons or other controls by label
      await page.getByLabel(/from/i).selectOption?.({ label: /celsius/i });
      await page.getByLabel(/to/i).selectOption?.({ label: /fahrenheit/i });
    }

    const convertBtn = page.getByRole('button', { name: /convert/i }).first();
    await convertBtn.click();

    // Result: accept "212", "212°F", "212 F", etc.
    await expect(page.getByText(/212(\.0+)?\s*°?f/i)).toBeVisible();
  });

  test('COD-13: reset clears input (if reset exists)', async ({ page }) => {
    const input = page.getByRole('textbox').first();
    await input.fill('123');

    const reset = page.getByRole('button', { name: /reset/i });
    if (await reset.count()) {
      await reset.first().click();
      await expect(input).toHaveValue('');
    } else {
      test.skip(true, 'Reset control not present yet');
    }
  });
});
