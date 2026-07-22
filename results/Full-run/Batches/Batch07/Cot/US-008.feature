# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: transactions
#      - Columns: transid, username, time, amount
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - User must be logged in to view order history (implied by the user story).
#    - If the user has no past orders, a message should indicate that there are no orders found.
#    - If a database error occurs while fetching order details, an appropriate error message should be displayed.

Feature: Order History
  As a customer
  I want to view my order history
  So that I can see my previous purchases

  Background:
    Given the customer is logged in

  Scenario: View order history with past orders
    Given the customer requests their order history
    When the history is displayed
    Then the customer should see all their past orders

  Scenario: View order history with no past orders
    Given the customer has no past orders
    When the customer views order history
    Then the system should display the message "No orders found."

  Scenario: View order history with database error
    Given a database error occurs while fetching the order details
    When the customer tries to view orders
    Then the system should display the message "Unable to retrieve order details."