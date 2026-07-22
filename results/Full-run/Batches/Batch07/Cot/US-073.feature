# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, shipped
#    - Table: transactions
#      - Columns: transid, username, amount
#    - Table: user
#      - Columns: email, name
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For shipping an order, the admin must be logged in (userType must be "admin").
#    - If the order has already been shipped (shipped = 1), an error message should be displayed.
#    - If the admin is not logged in, they should be redirected to the login page.

Feature: Order Shipping
  As an Admin
  I want to ship orders to customers once they are processed
  So that users are notified of their order status

  Scenario: Successfully ship a valid order
    Given the admin is logged in
    And the order with ID "TR10001" exists
    And the order with ID "TR10001" has "shipped" of 0
    When the admin ships the order with ID "TR10001"
    Then the user is notified
    And the order with ID "TR10001" should have "shipped" of 1

  Scenario: Attempt to ship an already shipped order
    Given the admin is logged in
    And the order with ID "TR10001" exists
    And the order with ID "TR10001" has "shipped" of 1
    When the admin tries to ship the order with ID "TR10001"
    Then an error message is shown

  Scenario: Admin tries to ship orders while logged out
    Given the admin is not logged in
    When the admin tries to ship the order with ID "TR10001"
    Then they are redirected to the "login" page