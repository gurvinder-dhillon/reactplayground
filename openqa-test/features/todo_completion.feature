Feature: Todo Item Completion
  Testing marking todo items as complete and verifying their state.

  Scenario: Mark a todo item as completed
    * Navigate to "https://demo.playwright.dev/todomvc/#/"
    * Type "Finish report" into the new todo input field and press Enter
    * Click the checkbox next to "Finish report" to mark it as complete
    * Verify "Finish report" has a strikethrough style indicating it is completed
    * Click the "Completed" filter link
    * Verify "Finish report" appears in the completed list

  @intentional-fail
  Scenario: Completed item should still appear in the active filter (expected to fail)
    * Navigate to "https://demo.playwright.dev/todomvc/#/"
    * Type "Clean the house" into the new todo input field and press Enter
    * Click the checkbox next to "Clean the house" to mark it as complete
    * Click the "Active" filter link
    * Verify "Clean the house" is visible in the active todo list
