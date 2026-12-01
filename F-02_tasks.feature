@F-02
Feature: Tasks
  As the user
  I want to create, rename, and delete tasks
  So that my list reflects what I actually need to do

  Background:
    Given the app is open on the task list

  @REQ-010 @REQ-011 @REQ-012 @smoke
  Scenario: A new task is created at the top of the list with status To do
    Given the task list contains:
      | title  | status |
      | Task A | To do  |
    When I add a task "Task B"
    Then the task list order is:
      | title  |
      | Task B |
      | Task A |
    And the task "Task B" has status "To do"

  @REQ-013 @regression
  Scenario Outline: Blank titles do not create a task
    When I try to add a task with a title that is <input>
    Then the task list contains 0 tasks

    Examples:
      | input              |
      | empty              |
      | only spaces        |
      | only line breaks   |

  @REQ-013 @regression
  Scenario: Leading and trailing whitespace is trimmed
    When I add a task "   Buy milk   "
    Then the task list contains a task with the exact title "Buy milk"

  @REQ-014 @regression
  Scenario Outline: Title length limit of 150 characters
    When I type a task title of <typed> characters
    Then the title field contains <kept> characters

    Examples:
      | typed | kept |
      | 149   | 149  |
      | 150   | 150  |
      | 151   | 150  |

  @REQ-014 @regression
  Scenario: Pasted text longer than 150 characters is truncated
    When I paste a text of 200 characters into the task title field
    Then the title field contains the first 150 characters of the pasted text

  @REQ-015 @smoke
  Scenario: Rename a task
    Given the task list contains:
      | title    | status |
      | Buy milk | To do  |
    When I rename the task "Buy milk" to "Buy oat milk"
    Then the task list contains a task with the exact title "Buy oat milk"
    And the task "Buy oat milk" keeps its position and status

  @REQ-015 @regression
  Scenario Outline: Renaming to a blank title restores the previous title
    Given the task list contains:
      | title    | status |
      | Buy milk | To do  |
    When I rename the task "Buy milk" to a title that is <input>
    Then the task list contains a task with the exact title "Buy milk"

    Examples:
      | input       |
      | empty       |
      | only spaces |

  @REQ-016 @smoke
  Scenario: Delete a task without a confirmation dialog, together with its sub-tasks
    Given the task list contains:
      | title  | status      |
      | Task A | In progress |
    And the task "Task A" has sub-tasks:
      | title | status |
      | Sub 1 | Done   |
      | Sub 2 | To do  |
    When I delete the task "Task A"
    Then no confirmation dialog is shown
    And the task list contains 0 tasks
    And the sub-tasks "Sub 1" and "Sub 2" no longer exist

  @REQ-017 @smoke
  Scenario: Undo restores a deleted task exactly as it was
    Given the task list contains:
      | title  | status      |
      | Task A | To do       |
      | Task B | In progress |
      | Task C | To do       |
    And the task "Task B" has sub-tasks:
      | title | status |
      | Sub 1 | Done   |
      | Sub 2 | To do  |
    And the task "Task B" recurs weekly on "Sunday, Wednesday"
    When I delete the task "Task B"
    And I tap "Undo" within 8 seconds
    Then the task list order is:
      | title  |
      | Task A |
      | Task B |
      | Task C |
    And the task "Task B" has status "In progress"
    And the task "Task B" has sub-tasks:
      | title | status |
      | Sub 1 | Done   |
      | Sub 2 | To do  |
    And the task "Task B" recurs weekly on "Sunday, Wednesday"

  @REQ-017 @regression
  Scenario: Deletion becomes final after 8 seconds
    Given the task list contains:
      | title  | status |
      | Task A | To do  |
    When I delete the task "Task A"
    And 8 seconds pass
    Then the "Undo" action is no longer shown
    And the task "Task A" no longer exists after restarting the app

  @REQ-018 @regression
  Scenario: A second deletion makes the first one final
    Given the task list contains:
      | title  | status |
      | Task A | To do  |
      | Task B | To do  |
    When I delete the task "Task A"
    And I delete the task "Task B" within 8 seconds
    And I tap "Undo"
    Then the task list contains:
      | title  |
      | Task B |
    And the task "Task A" no longer exists

  @REQ-019 @regression @device
  Scenario Outline: Titles in Hebrew, English, mixed direction, and emoji display correctly
    When I add a task with the test title "<title id>"
    Then the task title is displayed exactly as the test title "<title id>"
    And its reading order is correct for "<direction>"

    Examples:
      | title id    | direction           |
      | HE-ONLY     | right-to-left       |
      | EN-ONLY     | left-to-right       |
      | HE-EN-MIXED | mixed, Hebrew first |
      | EN-HE-MIXED | mixed, English first|
      | HE-DIGITS   | right-to-left       |
      | HE-EMOJI    | right-to-left       |
