# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: transactions
#      - Columns: transid, username, time, amount
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - User must have opted in for notifications and have placed at least one order to receive notifications.
#    - If the user has no orders, they should not receive any notifications.
#    - If the notification preference is not set, the user should be prompted to update them.

Feature: Order Notification System

  @ignore
  Scenario: User receives notification when order status changes
    Given the customer is logged in
    And the customer has opted in for notifications
    And the customer has placed an order with ID "TR10001"
    When the order status for order ID "TR10001" changes
    Then the customer should receive a notification regarding the update

  @ignore
  Scenario: User does not receive notification when there are no orders
    Given the customer is logged in
    And the customer has opted in for notifications
    And the customer has no orders
    When the order status changes
    Then the customer should not receive any notifications

  @ignore
  Scenario: User is prompted to update notification preferences if not set
    Given the customer is logged in
    And the customer has placed an order with ID "TR10001"
    And the customer has not set notification preferences
    When the order status for order ID "TR10001" changes
    Then the customer should be prompted to update their notification preferences