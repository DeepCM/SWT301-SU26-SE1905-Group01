# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: transactions
#      - Columns: transid, username, time, amount
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - The user must be logged in to view order statuses.
#    - If the user has legitimate orders, the system should display the current status of each order.
#    - If there are no orders, a message indicating no orders are found should appear.
#    - If a server error occurs while retrieving order statuses, an error message should inform the user.

Feature: Order Status Retrieval
  As a customer
  I want to check the status of my orders
  So that I know when to expect my products

  Background:
    Given the customer is logged in

  Scenario: View order statuses successfully
    Given the customer has legitimate orders
    When the customer requests to view order statuses
    Then the user should see the current status of each order

  Scenario: No orders to view
    Given the customer has no orders to view
    When the customer accesses order history
    Then a message indicating no orders are found should appear

  Scenario: Server error while retrieving order statuses
    Given a server error occurs while retrieving order statuses
    When the customer attempts to check status
    Then an error message should inform them