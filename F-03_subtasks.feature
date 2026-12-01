@F-03
Feature: Sub-tasks
  As the user
  I want to break a task into sub-tasks
  So that I can track the steps of bigger tasks

  Background:
    Given the app is open on the task list
    And the task list contains:
      | title    | status |
      | Shopping | To do  |

  @REQ-030 @REQ-031 @smoke
  Scenario: A new sub-task is added at the end with status To do
    Given the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | To do  |
    When I add a sub-task "Bread" to the task "Shopping"
    Then the task "Shopping" has sub-tasks in this order:
      | title | status |
      | Milk  | To do  |
      | Bread | To do  |

  @REQ-030 @regression
  Scenario Outline: Sub-task titles follow the task title rules
    When I try to add a sub-task to the task "Shopping" with a title of <input>
    Then the task "Shopping" has <count> sub-tasks

    Examples:
      | input                   | count |
      | only whitespace         | 0     |
      | 150 characters          | 1     |

  @REQ-030 @regression
  Scenario: Sub-task title input stops at 150 characters
    When I type a sub-task title of 151 characters
    Then the title field contains 150 characters

  @REQ-032 @smoke
  Scenario: Rename a sub-task
    Given the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | To do  |
    When I rename the sub-task "Milk" of the task "Shopping" to "Oat milk"
    Then the task "Shopping" has sub-tasks in this order:
      | title    | status |
      | Oat milk | To do  |

  @REQ-032 @regression
  Scenario: Renaming a sub-task to a blank title restores the previous title
    Given the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | To do  |
    When I rename the sub-task "Milk" of the task "Shopping" to "   "
    Then the task "Shopping" has a sub-task with the exact title "Milk"

  @REQ-032 @smoke
  Scenario: Delete a sub-task and undo the deletion
    Given the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | To do  |
      | Bread | Done   |
      | Eggs  | To do  |
    When I delete the sub-task "Bread" of the task "Shopping"
    Then no confirmation dialog is shown
    When I tap "Undo" within 8 seconds
    Then the task "Shopping" has sub-tasks in this order:
      | title | status |
      | Milk  | To do  |
      | Bread | Done   |
      | Eggs  | To do  |

  @REQ-033 @manual
  Scenario: Sub-tasks are displayed grouped under their parent task
    Given the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | To do  |
      | Bread | To do  |
    Then the sub-tasks "Milk" and "Bread" are displayed under the task "Shopping"
    And they are visually distinguishable from tasks

  @REQ-034 @regression
  Scenario: A sub-task cannot contain sub-tasks
    Given the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | To do  |
    Then the sub-task "Milk" offers no action to add a sub-task
