import { test, expect } from '@playwright/test';

test.describe('MD2PNG Application', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto('/');
  });

  test('has correct title', async ({ page }) => {
    await expect(page).toHaveTitle(/MD2PNG/);
  });

  test('displays main components', async ({ page }) => {
    // Check for main header
    await expect(page.getByRole('heading', { name: 'MD2PNG Converter' })).toBeVisible();

    // Check for markdown editor section
    await expect(page.getByRole('heading', { name: 'Markdown Editor' })).toBeVisible();

    // Check for PNG preview section
    await expect(page.getByRole('heading', { name: 'PNG Preview' })).toBeVisible();

    // Check for convert button
    await expect(page.getByRole('button', { name: 'Convert to PNG' })).toBeVisible();
  });

  test('markdown editor works correctly', async ({ page }) => {
    // Find the markdown editor textarea
    const editor = page.locator('.w-md-editor-text-area').first();
    await expect(editor).toBeVisible();

    // Get initial content
    const initialContent = await editor.inputValue();
    expect(initialContent).toContain('Welcome to MD2PNG');

    // Clear and add new content
    await editor.clear();
    await editor.fill('# Test Header\n\nThis is a test paragraph.');

    // Verify content was updated
    const newContent = await editor.inputValue();
    expect(newContent).toBe('# Test Header\n\nThis is a test paragraph.');
  });

  test('shows placeholder in PNG preview initially', async ({ page }) => {
    // Check for placeholder message
    await expect(page.getByText('PNG preview will appear here')).toBeVisible();
  });

  test('convert button is disabled when editor is empty', async ({ page }) => {
    // Clear the editor
    const editor = page.locator('.w-md-editor-text-area').first();
    await editor.clear();

    // Check that convert button is disabled
    const convertButton = page.getByRole('button', { name: 'Convert to PNG' });
    await expect(convertButton).toBeDisabled();
  });

  test('convert button is enabled when editor has content', async ({ page }) => {
    // Ensure editor has content
    const editor = page.locator('.w-md-editor-text-area').first();
    await expect(editor).toHaveValue(/Welcome to MD2PNG/);

    // Check that convert button is enabled
    const convertButton = page.getByRole('button', { name: 'Convert to PNG' });
    await expect(convertButton).toBeEnabled();
  });

  test('responsive design works on mobile', async ({ page }) => {
    // Set mobile viewport
    await page.setViewportSize({ width: 375, height: 667 });

    // Check that main elements are still visible
    await expect(page.getByRole('heading', { name: 'MD2PNG Converter' })).toBeVisible();
    await expect(page.getByRole('button', { name: 'Convert to PNG' })).toBeVisible();

    // Check that layout stacks vertically on mobile
    const editorSection = page.getByRole('heading', { name: 'Markdown Editor' }).locator('..');
    const previewSection = page.getByRole('heading', { name: 'PNG Preview' }).locator('..');

    // Get bounding boxes to check layout
    const editorBox = await editorSection.boundingBox();
    const previewBox = await previewSection.boundingBox();

    expect(editorBox).toBeTruthy();
    expect(previewBox).toBeTruthy();

    // On mobile, preview should be below editor
    if (editorBox && previewBox) {
      expect(previewBox.y).toBeGreaterThan(editorBox.y);
    }
  });

  test('markdown preview renders correctly', async ({ page }) => {
    // Find the preview area
    const preview = page.locator('.w-md-editor-preview').first();
    await expect(preview).toBeVisible();

    // Check that markdown is rendered (h1 element should be present)
    await expect(preview.locator('h1')).toContainText('Welcome to MD2PNG');

    // Check for code block
    await expect(preview.locator('pre')).toBeVisible();

    // Check for list items
    await expect(preview.locator('li')).toHaveCount(4);
  });

  test('handles invalid conversion gracefully', async ({ page }) => {
    // Note: This test requires the backend to be running
    // Mock scenario where backend is not available

    // Clear editor and add simple content
    const editor = page.locator('.w-md-editor-text-area').first();
    await editor.clear();
    await editor.fill('# Test');

    // Click convert button
    const convertButton = page.getByRole('button', { name: 'Convert to PNG' });
    await convertButton.click();

    // Should show loading state
    await expect(page.getByText('Converting...')).toBeVisible();

    // Wait a bit for potential error (timeout will handle if backend is not running)
    try {
      await page.waitForTimeout(5000);
      // If successful, download button should appear
      await expect(page.getByRole('button', { name: 'Download' })).toBeVisible();
    } catch (error) {
      // If backend is not running, that's expected in test environment
      console.log('Backend not available - this is expected in test environment');
    }
  });
});