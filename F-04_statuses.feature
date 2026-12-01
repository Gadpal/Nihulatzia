@F-04
Feature: Statuses
  As the user
  I want to change an item's status with a single tap
  So that updating my progress takes no effort

  Background:
    Given the app is open on the task list

  @REQ-040 @REQ-041 @smoke
  Scenario Outline: Tapping the status circle of a task cycles its status
    Given the task list contains:
      | title  | status   |
      | Task A | <before> |
    And the task "Task A" has no sub-tasks
    When I tap the status circle of the task "Task A"
    Then the task "Task A" has status "<after>"

    Examples:
      | before      | after       |
      | To do       | In progress |
      | In progress | Done        |
      | Done        | To do       |

  @REQ-040 @REQ-041 @smoke
  Scenario Outline: Tapping the status circle of a sub-task cycles its status
    Given the task list contains:
      | title  | status      |
      | Task A | In progress |
    And the task "Task A" has sub-tasks:
      | title | status   |
      | Sub 1 | <before> |
      | Sub 2 | To do    |
    When I tap the status circle of the sub-task "Sub 1" of the task "Task A"
    Then the sub-task "Sub 1" has status "<after>"

    Examples:
      | before      | after       |
      | To do       | In progress |
      | In progress | Done        |
      | Done        | To do       |

  @REQ-042 @manual
  Scenario: Each status has a distinct look and Done items are struck through
    Given the task list contains:
      | title  | status      |
      | Task A | To do       |
      | Task B | In progress |
      | Task C | Done        |
    Then the three status circles look different from each other
    And the title of "Task C" is struck through and dimmed
    And the titles of "Task A" and "Task B" are not struck through

  @REQ-043 @regression @device
  Scenario: A status change survives a force stop
    Given the task list contains:
      | title  | status |
      | Task A | To do  |
    When I tap the status circle of the task "Task A"
    And the app is force-stopped immediately
    And I open the app
    Then the task "Task A" has status "In progress"
