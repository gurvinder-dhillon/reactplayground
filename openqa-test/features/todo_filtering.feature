Feature: Todo List Filtering
  Testing the All, Active, and Completed filter views in the TodoMVC app.

  Scenario: Filter active todos after completing one
    * Navigate to "https://demo.playwright.dev/todomvc/#/"
    * Type "Task Alpha" into the new todo input field and press Enter
    * Type "Task Beta" into the new todo input field and press Enter
    * Type "Task Gamma" into the new todo input field and press Enter
    * Click the checkbox next to "Task Alpha" to mark it as complete
    * Click the "Active" filter link
    * Verify exactly 2 items are visible in the todo list
    * Verify "Task Beta" and "Task Gamma" are visible

  @intentional-fail
  Scenario: All filter should show only 5 items when 3 were added (expected to fail)
    * Navigate to "https://demo.playwright.dev/todomvc/#/"
    * Type "Item One" into the new todo input field and press Enter
    * Type "Item Two" into the new todo input field and press Enter
    * Type "Item Three" into the new todo input field and press Enter
    * Click the "All" filter link
    * Verify exactly 5 todo items are visible in the list
