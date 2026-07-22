# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - The user table is impacted as it contains the admin's login credentials.
#    - The transactions table may be indirectly impacted as it logs activities that the admin may want to monitor.
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - The admin must be logged in to access the system logs.
#    - If no logs are available, a notification should be displayed.
#    - If there is a database error while retrieving logs, an appropriate error message should be shown.

Feature: Admin System Logs

  Scenario: Admin views system logs successfully
    Given the admin is logged in
    When they access the system logs
    Then they see all recent activities

  Scenario: Admin checks logs when no logs are available
    Given the admin is logged in
    And no logs are available
    When the admin checks logs
    Then a notification says no logs exist

  Scenario: Admin checks logs when there is a database error
    Given the admin is logged in
    When logs are retrieved
    Then an appropriate error message is displayed