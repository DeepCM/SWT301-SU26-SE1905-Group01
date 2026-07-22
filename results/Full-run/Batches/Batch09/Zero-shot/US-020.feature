Feature: Admin Notification of System Events

  Scenario: Admin receives notifications for system events
    Given the admin is logged in
    Given system events occur that require admin attention
    When the admin is notified
    Then the admin should see all relevant details

  Scenario: Admin misses alerts due to notification system failure
    Given the admin is logged in
    Given there is a failure in the notification system
    When the admin expects to receive alerts
    Then the admin should miss alerts about critical order events

  Scenario: Admin is overloaded with notifications
    Given the admin is logged in
    Given an administrator is overloaded with notifications
    When important alerts are delivered
    Then the delivery of important alerts may be compromised