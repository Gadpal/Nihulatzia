@F-09
Feature: Automatic backup
  As the user
  I want my data backed up to my Google account
  So that I do not lose my tasks when I reinstall the app or change phones

  @REQ-091 @manual @device
  Scenario: All data is restored after reinstalling the app
    Given Android Auto Backup is enabled for the device's Google account
    And the app contains:
      | data                     | example                              |
      | tasks in a custom order  | Task C, Task A, Task B               |
      | statuses                 | To do, In progress, Done             |
      | sub-tasks                | 2 sub-tasks under "Task A"           |
      | recurrence               | "Task B" recurs weekly on "Sunday"   |
      | archive                  | 1 archived task, 1 occurrence record |
    And a backup has been forced with "adb shell bmgr backupnow"
    When I uninstall the app
    And I install the app again on the same device and Google account
    And I open the app
    Then all the data listed above is present and unchanged
