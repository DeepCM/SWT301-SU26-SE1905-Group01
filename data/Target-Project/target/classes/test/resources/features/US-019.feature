# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: transactions
#      - Columns: transid, username, time, amount
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For notifications, the system must check if the user has active orders.
#    - If the notification service is down, the notification should fail to send.
#    - If the user has opted out of notifications, they should not receive any alerts regarding order status changes.

Feature: Order Notification System

  @ignore
  Scenario: Customer receives notification about order status change
    Given a customer is logged in
    And the customer has active orders
    When an order status changes
    Then the customer should receive the message concerning their order

  @ignore
  Scenario: Notification service is down
    Given a customer is logged in
    And the customer has active orders
    When an order status changes
    Then the notification should fail to send

  @ignore
  Scenario: User has opted out of order notifications
    Given a customer is logged in
    And the customer has opted out of order notifications
    Then they should not receive any alert regarding status changes