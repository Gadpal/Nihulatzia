@F-05 @REQ-050
Feature: Status propagation between tasks and sub-tasks
  As the user
  I want a task and its sub-tasks to stay consistent automatically
  So that I never have to fix statuses by hand

  Rules are defined in the SRS, section 4 (ST-01 to ST-10).
  ST-10 (no rule chains) is verified by unit tests (NFR-08).

  Background:
    Given the app is open on the task list

  @ST-01 @smoke
  Scenario: Completing the last open sub-task completes the task
    Given the task list contains:
      | title    | status      |
      | Shopping | In progress |
    And the task "Shopping" has sub-tasks:
      | title | status      |
      | Milk  | Done        |
      | Bread | In progress |
    When I tap the status circle of the sub-task "Bread" of the task "Shopping"
    Then the sub-task "Bread" has status "Done"
    And the task "Shopping" has status "Done"

  @ST-02 @smoke
  Scenario: Completing a task completes all its sub-tasks
    Given the task list contains:
      | title    | status      |
      | Shopping | In progress |
    And the task "Shopping" has sub-tasks:
      | title | status      |
      | Milk  | To do       |
      | Bread | In progress |
    When I tap the status circle of the task "Shopping"
    Then the task "Shopping" has status "Done"
    And all sub-tasks of the task "Shopping" have status "Done"

  @ST-03 @smoke
  Scenario: Reopening a sub-task of a Done task sets the task to In progress
    Given the task list contains:
      | title    | status |
      | Shopping | Done   |
    And the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | Done   |
      | Bread | Done   |
    When I tap the status circle of the sub-task "Milk" of the task "Shopping"
    Then the sub-task "Milk" has status "To do"
    And the task "Shopping" has status "In progress"

  @ST-04 @smoke
  Scenario: Starting a sub-task starts its To do task
    Given the task list contains:
      | title    | status |
      | Shopping | To do  |
    And the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | To do  |
      | Bread | To do  |
    When I tap the status circle of the sub-task "Milk" of the task "Shopping"
    Then the sub-task "Milk" has status "In progress"
    And the task "Shopping" has status "In progress"

  @ST-05 @regression
  Scenario: Deleting a task deletes its sub-tasks
    Given the task list contains:
      | title    | status |
      | Shopping | To do  |
    And the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | To do  |
    When I delete the task "Shopping"
    And 8 seconds pass
    Then the sub-task "Milk" no longer exists

  @ST-06 @REQ-051 @smoke
  Scenario: Manually reopening a Done task keeps its sub-tasks Done and does not re-complete it
    Given the task list contains:
      | title    | status |
      | Shopping | Done   |
    And the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | Done   |
      | Bread | Done   |
    When I tap the status circle of the task "Shopping"
    Then the task "Shopping" has status "To do"
    And all sub-tasks of the task "Shopping" have status "Done"

  @ST-07 @regression
  Scenario: Adding a sub-task to a Done task sets the task to In progress
    Given the task list contains:
      | title    | status |
      | Shopping | Done   |
    And the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | Done   |
    When I add a sub-task "Eggs" to the task "Shopping"
    Then the sub-task "Eggs" has status "To do"
    And the task "Shopping" has status "In progress"

  @ST-08 @regression
  Scenario: Deleting the last open sub-task completes the task
    Given the task list contains:
      | title    | status      |
      | Shopping | In progress |
    And the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | Done   |
      | Bread | To do  |
    When I delete the sub-task "Bread" of the task "Shopping"
    Then the task "Shopping" has status "Done"

  @ST-08 @regression
  Scenario: Undo of a sub-task deletion also reverts the rule result
    Given the task list contains:
      | title    | status      |
      | Shopping | In progress |
    And the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | Done   |
      | Bread | To do  |
    When I delete the sub-task "Bread" of the task "Shopping"
    And I tap "Undo" within 8 seconds
    Then the task "Shopping" has status "In progress"
    And the sub-task "Bread" has status "To do"

  @ST-08 @ST-09 @regression
  Scenario: Deleting the only sub-task leaves the task status unchanged
    Given the task list contains:
      | title    | status      |
      | Shopping | In progress |
    And the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | To do  |
    When I delete the sub-task "Milk" of the task "Shopping"
    Then the task "Shopping" has status "In progress"
