Feature: Order Notification

  Scenario: Customer receives notification about order status change
    Given a "order" with ID "TR10001" exists
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    Given the order status changes
    When the notification is sent
    Then the customer should receive the message concerning their order

  Scenario: Notification service is down
    Given a "order" with ID "TR10001" exists
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    Given there is an issue with the notification service
    When the order status changes
    Then the notification should fail to send

  Scenario: User has opted out of order notifications
    Given a "order" with ID "TR10001" exists
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    Given the user has opted out of order notifications
    Then they should not receive any alert regarding status changes