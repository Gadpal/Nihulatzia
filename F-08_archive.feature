@F-08
Feature: Archive with automatic purge
  As the user
  I want finished tasks to leave my list but stay available for a while
  So that my list stays clean and I can still recover something

  Background:
    Given today is "Sunday 2026-11-15" at "10:00"
    And the app is open on the task list

  @REQ-080 @smoke
  Scenario: A Done task stays in the list for the rest of the day, then moves to the archive
    Given the task list contains:
      | title    | status |
      | Shopping | To do  |
    And the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | Done   |
    When I mark the task "Shopping" as Done
    And I close the app and open it again at "21:00"
    Then the task "Shopping" is in the task list with status "Done"
    When I open the app on "Monday 2026-11-16" at "08:00"
    Then the task "Shopping" is not in the task list
    And the archive contains the task "Shopping" with the sub-task "Milk"

  @REQ-081 @regression
  Scenario: A task reopened before the day rollover is not archived
    Given the task list contains:
      | title    | status |
      | Shopping | To do  |
    When I mark the task "Shopping" as Done
    And I tap the status circle of the task "Shopping"
    And I open the app on "Monday 2026-11-16" at "08:00"
    Then the task "Shopping" is in the task list with status "To do"
    And the archive is empty

  @REQ-082 @smoke
  Scenario: The archive is opened from the top-bar menu and lists newest first
    Given the archive contains:
      | title    | completed at     |
      | Shopping | 2026-11-10 18:00 |
      | Dentist  | 2026-11-12 09:30 |
      | Laundry  | 2026-11-11 20:00 |
    When I open the archive from the top-bar menu
    Then the archive lists, in this order:
      | title    | completed date |
      | Dentist  | 2026-11-12     |
      | Laundry  | 2026-11-11     |
      | Shopping | 2026-11-10     |

  @REQ-083 @smoke
  Scenario: Restore an archived task to the top of the list as To do
    Given the task list contains:
      | title  | status |
      | Task A | To do  |
    And the archive contains the task "Shopping" with sub-tasks:
      | title | status |
      | Milk  | Done   |
      | Bread | Done   |
    When I restore the task "Shopping" from the archive
    Then the task list order is:
      | title    |
      | Shopping |
      | Task A   |
    And the task "Shopping" has status "To do"
    And the task "Shopping" has sub-tasks:
      | title | status |
      | Milk  | Done   |
      | Bread | Done   |
    And the archive does not contain the task "Shopping"

  @REQ-084 @regression
  Scenario: Occurrence records of recurring tasks cannot be restored
    Given the archive contains an occurrence record for the recurring task "Workout"
    When I open the archive from the top-bar menu
    Then the occurrence record "Workout" offers no restore action

  @REQ-085 @REQ-086 @smoke
  Scenario Outline: Archived items are purged 30 days after archiving
    Given the archive contains the task "Shopping" archived on "2026-11-16"
    When I open the app on "<date>" at "08:00"
    Then the archive <result> the task "Shopping"

    Examples:
      | date       | result           |
      | 2026-12-15 | contains         |
      | 2026-12-16 | does not contain |
      | 2026-12-20 | does not contain |

  @REQ-087 @regression
  Scenario: Delete an archived item manually
    Given the archive contains the task "Shopping"
    When I delete the task "Shopping" from the archive
    Then the archive does not contain the task "Shopping"
