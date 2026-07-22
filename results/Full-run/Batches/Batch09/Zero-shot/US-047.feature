Feature: Order Notification

  Scenario: User receives notification when order status changes
    Given the customer is logged in
    And the customer has opted in for notifications
    And a "order" with ID "TR10001" exists
    When the order status changes
    Then the customer should receive a notification regarding the update

  Scenario: User does not receive notification when there are no orders
    Given the customer is logged in
    And the customer has opted in for notifications
    And the customer has no orders
    When the order status changes
    Then the customer should not receive any notifications

  Scenario: User is prompted to update notification preferences if not set
    Given the customer is logged in
    And the customer has placed an order
    And the customer has not set notification preferences
    When the order status changes
    Then the customer should be prompted to update their notification preferences