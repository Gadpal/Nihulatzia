@GEN
Feature: General UI and reliability
  Cross-cutting requirements that apply to every screen.

  @REQ-101 @regression @device
  Scenario: The app stays in light theme when the system uses dark mode
    Given the system dark mode is on
    When I open the app
    Then every screen of the app uses the light theme

  @REQ-102 @regression @device
  Scenario: The app stays in portrait orientation
    Given the app is open on the task list
    When I rotate the device to landscape
    Then the app stays in portrait orientation

  @NFR-03 @regression @device
  Scenario Outline: No data loss when the app is interrupted right after a change
    Given the app is open on the task list
    When I add a task "Task A"
    And <interruption>
    And I open the app
    Then the task list contains a task with the exact title "Task A"

    Examples:
      | interruption                         |
      | the app is killed from recent apps   |
      | the app is force-stopped in Settings |
      | the device is restarted              |
