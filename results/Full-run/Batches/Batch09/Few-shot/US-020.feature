Feature: Admin Notification of System Events

  Scenario: Admin receives notifications for system events
    Given the admin is logged in
    Given system events occur that require admin attention
    When the admin is notified
    Then the admin should see all relevant details
    Then the admin should be redirected to the "adminHome" page

  Scenario: Admin misses critical order event alerts due to notification failure
    Given the admin is logged in
    Given there is a failure in the notification system
    When the admin checks for notifications
    Then the admin should not see alerts about critical order events
    Then the system should display the message "No new notifications"

  Scenario: Admin is overloaded with notifications
    Given the admin is logged in
    Given the admin's notification threshold is exceeded
    When the admin receives notifications
    Then the delivery of important alerts may be compromised
    Then the system should display the message "You have too many notifications"