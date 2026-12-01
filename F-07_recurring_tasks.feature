@F-07
Feature: Recurring tasks
  As the user
  I want tasks that come back on a schedule
  So that routines reappear without retyping them

  Day rollover happens when the app is launched or returns to the
  foreground on a later calendar day (device local time, midnight).

  Background:
    Given today is "Sunday 2026-11-15" at "10:00"
    And the app is open on the task list

  @REQ-070 @smoke
  Scenario Outline: Set a task as recurring
    Given the task list contains:
      | title   | status |
      | Workout | To do  |
    When I set the task "Workout" to recur <schedule>
    Then the task "Workout" recurs <schedule>

    Examples:
      | schedule                         |
      | daily                            |
      | weekly on "Sunday"               |
      | weekly on "Sunday, Wednesday"    |
      | weekly on "Sunday to Saturday"   |

  @REQ-071 @regression
  Scenario: Edit and remove a recurrence
    Given the task list contains:
      | title   | status |
      | Workout | To do  |
    And the task "Workout" recurs weekly on "Sunday"
    When I change the recurrence of the task "Workout" to daily
    Then the task "Workout" recurs daily
    When I remove the recurrence of the task "Workout"
    Then the task "Workout" does not recur
    And the task "Workout" shows no recurrence indicator

  @REQ-072 @regression
  Scenario: Sub-tasks cannot recur
    Given the task list contains:
      | title   | status |
      | Workout | To do  |
    And the task "Workout" has sub-tasks:
      | title   | status |
      | Stretch | To do  |
    Then the sub-task "Stretch" offers no recurrence option

  @REQ-073 @manual
  Scenario: A recurring task shows a recurrence indicator
    Given the task list contains:
      | title   | status |
      | Workout | To do  |
      | Laundry | To do  |
    And the task "Workout" recurs daily
    Then the task "Workout" shows a recurrence indicator
    And the task "Laundry" shows no recurrence indicator

  @REQ-074 @smoke
  Scenario: Completing a recurring task creates an occurrence record in the archive
    Given the task list contains:
      | title   | status      |
      | Workout | In progress |
    And the task "Workout" recurs daily
    And the task "Workout" has sub-tasks:
      | title   | status |
      | Stretch | Done   |
      | Run     | To do  |
    When I tap the status circle of the task "Workout"
    Then the archive contains an occurrence record:
      | title   | sub-tasks    | completed at          |
      | Workout | Stretch, Run | 2026-11-15 10:00      |
    And the occurrence record cannot be restored

  @REQ-075 @REQ-079 @smoke
  Scenario: A Done recurring task stays in place until its next occurrence
    Given the task list contains:
      | title   | status |
      | Task A  | To do  |
      | Workout | To do  |
      | Task B  | To do  |
    And the task "Workout" recurs weekly on "Sunday, Wednesday"
    When I mark the task "Workout" as Done
    And I open the app on "Tuesday 2026-11-17" at "09:00"
    Then the task list order is:
      | title   |
      | Task A  |
      | Workout |
      | Task B  |
    And the task "Workout" has status "Done"
    And the archive contains no archived task "Workout"

  @REQ-076 @smoke
  Scenario Outline: A Done recurring task resets on its next occurrence day
    Given the task list contains:
      | title   | status |
      | Task A  | To do  |
      | Workout | To do  |
    And the task "Workout" recurs <schedule>
    And the task "Workout" has sub-tasks:
      | title   | status |
      | Stretch | To do  |
    When I mark the task "Workout" as Done
    And I open the app on "<next open>" at "<time>"
    Then the task "Workout" has status "<status>"
    And the sub-task "Stretch" has status "<status>"
    And the task "Workout" is still the second task in the list

    Examples:
      | schedule                      | next open            | time  | status |
      | daily                         | Sunday 2026-11-15    | 23:59 | Done   |
      | daily                         | Monday 2026-11-16    | 00:00 | To do  |
      | weekly on "Sunday, Wednesday" | Tuesday 2026-11-17   | 12:00 | Done   |
      | weekly on "Sunday, Wednesday" | Wednesday 2026-11-18 | 07:00 | To do  |

  @REQ-076 @regression
  Scenario: Reset also happens when the app returns to the foreground after midnight
    Given the task list contains:
      | title   | status |
      | Workout | To do  |
    And the task "Workout" recurs daily
    When I mark the task "Workout" as Done
    And the app goes to the background at "23:50"
    And the app returns to the foreground on "Monday 2026-11-16" at "00:10"
    Then the task "Workout" has status "To do"

  @REQ-077 @regression
  Scenario: Several missed occurrence days cause a single reset
    Given the task list contains:
      | title   | status |
      | Workout | To do  |
    And the task "Workout" recurs daily
    When I mark the task "Workout" as Done
    And I open the app on "Thursday 2026-11-19" at "09:00"
    Then the task "Workout" has status "To do"
    And the task list contains exactly 1 task titled "Workout"
    And the archive contains exactly 1 occurrence record for "Workout"

  @REQ-078 @regression
  Scenario: An unfinished recurring task is left unchanged on its occurrence day
    Given the task list contains:
      | title   | status      |
      | Workout | In progress |
    And the task "Workout" recurs daily
    When I open the app on "Monday 2026-11-16" at "09:00"
    Then the task "Workout" has status "In progress"
    And the task list contains exactly 1 task titled "Workout"
