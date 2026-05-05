Feature: Todo Item Creation
  Testing the ability to add new todo items on the TodoMVC app.

  Scenario: Add a single todo item
    * Navigate to "https://demo.playwright.dev/todomvc/#/"
    * Type "Buy groceries" into the new todo input field and press Enter
    * Verify "Buy groceries" is visible in the todo list
    * Verify the todo count shows 1 item left

  Scenario: Add multiple todo items in sequence
    * Navigate to "https://demo.playwright.dev/todomvc/#/"
    * Type "Walk the dog" into the new todo input field and press Enter
    * Type "Read a book" into the new todo input field and press Enter
    * Type "Write tests" into the new todo input field and press Enter
    * Verify all three items are visible in the todo list
    * Verify the todo count shows 3 items left
