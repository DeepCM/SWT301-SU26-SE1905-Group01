# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: transactions
#      - Columns: transid, username, time, amount
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - User must be logged in to view past orders.
#    - If the user has no prior orders, a message should be displayed indicating no orders exist.
#    - If the user attempts to access a specific order using an incorrect ID, an error message should be shown.
#    - If the user's session is expired, they should be redirected to the login page.

Feature: View Past Orders
  As a registered user
  I want to view details of my past orders
  So that I can track my purchases

  Background:
    Given the customer is logged in

  Scenario: User views their past orders successfully
    Given a "orders" with ID "TR10001" exists
    When the customer views their past orders
    Then the customer should see the order details for "TR10001"

  Scenario: User attempts to view order history when there are no prior orders
    Given the customer has no past orders
    When the customer views their past orders
    Then the system should display the message "No orders exist"

  Scenario: User tries to access a specific order using an incorrect ID
    Given a "orders" with ID "TR10001" does not exist
    When the customer attempts to view the order with ID "TR10001"
    Then the system should display the message "Order not found"

  Scenario: User accesses the order history with an expired session
    Given the customer has an expired session
    When the customer attempts to view their past orders
    Then the customer should be redirected to the "login" page