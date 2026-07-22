# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: transactions
#      - Columns: transid, username, time, amount
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - The admin must be logged in to view orders.
#    - If there are no orders, a message should be displayed stating there are no orders available.
#    - If there is a database access issue, an error notification should be shown.

Feature: View Orders Overview
  As an admin
  I want to view all orders
  So that I can track shipments efficiently

  Background:
    Given the admin is logged in

  Scenario: View all current orders
    Given there are orders
    When I view the orders overview
    Then I should see a list of all current orders

  Scenario: No orders placed
    Given no orders are placed
    When I view the orders overview
    Then I should see a message stating there are no orders available

  Scenario: Database access issue
    Given a database issue
    When I attempt to retrieve orders
    Then I should see an error notification indicating an access issue