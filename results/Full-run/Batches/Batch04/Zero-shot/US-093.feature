Feature: Admin System Logs

  Scenario: View recent activities in system logs
    Given the admin is logged in
    When the admin accesses the system logs
    Then they see all recent activities

  Scenario: No logs available
    Given the admin is logged in
    And no logs are available
    When the admin checks logs
    Then a notification says no logs exist

  Scenario: Log retrieval fails due to database error
    Given the admin is logged in
    And a potential database issue exists
    When logs are retrieved
    Then an appropriate error message is displayed