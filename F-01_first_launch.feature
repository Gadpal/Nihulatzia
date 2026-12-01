@F-01
Feature: First launch and default project
  As the only user of the app
  I want the app to open straight on my task list
  So that I can start adding tasks immediately

  Background:
    Given the app is freshly installed

  @REQ-001 @REQ-002 @smoke
  Scenario: First launch opens the task list of the default project
    When I open the app
    Then I see the task list screen
    And the top bar shows the string "default_project_name"
    And exactly 1 project exists

  @REQ-001 @regression
  Scenario: Relaunching the app does not create another project
    Given I have opened the app once
    When I close the app and open it again
    Then exactly 1 project exists

  @REQ-003 @smoke
  Scenario: The task list is empty on first launch
    When I open the app
    Then the task list contains 0 tasks

  @REQ-004 @smoke
  Scenario: Empty-state message is shown when there are no tasks
    When I open the app
    Then I see the empty-state message "empty_state_start_here"
    And the empty-state message points to the add-task action

  @REQ-004 @regression
  Scenario: Empty-state message hides with the first task and returns when the list is empty again
    Given I open the app
    When I add a task "Buy milk"
    Then I do not see the empty-state message
    When I delete the task "Buy milk"
    And 8 seconds pass
    Then I see the empty-state message "empty_state_start_here"
