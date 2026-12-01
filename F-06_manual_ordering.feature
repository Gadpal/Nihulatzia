@F-06
Feature: Manual ordering with drag and drop
  As the user
  I want to arrange tasks and sub-tasks by hand
  So that the list reflects my own priorities

  Background:
    Given the app is open on the task list
    And the task list contains:
      | title  | status |
      | Task A | To do  |
      | Task B | To do  |
      | Task C | To do  |

  @REQ-060 @smoke
  Scenario: Reorder tasks by drag and drop
    When I drag the task "Task C" above the task "Task A"
    Then the task list order is:
      | title  |
      | Task C |
      | Task A |
      | Task B |

  @REQ-061 @smoke
  Scenario: Reorder sub-tasks within their task
    Given the task "Task A" has sub-tasks:
      | title | status |
      | Sub 1 | To do  |
      | Sub 2 | To do  |
      | Sub 3 | To do  |
    When I drag the sub-task "Sub 3" above the sub-task "Sub 1" in the task "Task A"
    Then the task "Task A" has sub-tasks in this order:
      | title | status |
      | Sub 3 | To do  |
      | Sub 1 | To do  |
      | Sub 2 | To do  |

  @REQ-062 @regression
  Scenario: A sub-task cannot be moved into another task
    Given the task "Task A" has sub-tasks:
      | title | status |
      | Sub 1 | To do  |
    And the task "Task B" has no sub-tasks
    When I drag the sub-task "Sub 1" onto the task "Task B"
    Then the sub-task "Sub 1" is still the first sub-task of the task "Task A"
    And the task "Task B" has no sub-tasks

  @REQ-062 @regression
  Scenario: A sub-task cannot be promoted to a task
    Given the task "Task A" has sub-tasks:
      | title | status |
      | Sub 1 | To do  |
    When I drag the sub-task "Sub 1" between the tasks "Task B" and "Task C"
    Then the task list contains 3 tasks
    And the sub-task "Sub 1" is still the first sub-task of the task "Task A"

  @REQ-063 @regression
  Scenario: The manual order is kept after restarting the app
    When I drag the task "Task C" above the task "Task A"
    And I close the app and open it again
    Then the task list order is:
      | title  |
      | Task C |
      | Task A |
      | Task B |

  @REQ-064 @regression
  Scenario: Adding a task does not reorder existing tasks
    Given I drag the task "Task C" above the task "Task A"
    When I add a task "Task D"
    Then the task list order is:
      | title  |
      | Task D |
      | Task C |
      | Task A |
      | Task B |

  @REQ-064 @manual
  Scenario: No sorting option exists
    Then no screen or menu in the app offers a sort option

  @REQ-065 @manual @device
  Scenario: Drag and drop behaves correctly in the right-to-left layout
    When I drag the task "Task A" downward past the task "Task B"
    Then the dragged task follows my finger
    And the drop indicator appears where my finger is
    And the task "Task A" lands between "Task B" and "Task C"
