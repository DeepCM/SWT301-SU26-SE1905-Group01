Feature: Order Notification

  Scenario: Happy Path - Customer receives order status notification
    Given a "order" with ID "TR10001" exists
    When the customer receives a notification about the order status change
    Then the customer should receive the message concerning their order

  Scenario: Negative Path - Notification service is down
    Given a "order" with ID "TR10001" exists
    When there is an issue with the notification service
    Then the notification should fail to send

  Scenario: Boundary Case - User has opted out of order notifications
    Given a "order" with ID "TR10001" exists
    Given the customer has disabled notifications
    Then they should not receive any alert regarding status changes