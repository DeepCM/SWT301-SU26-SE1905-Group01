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
#    - The admin must be logged in to access the order history.
#    - If there are no orders available, an indication should be presented.
#    - If a database connection error occurs, an appropriate error message should be displayed.

Feature: Order History Management for Admin

  Background:
    Given the admin is logged in

  Scenario: Display all customers' orders
    Given the admin accesses the order history
    When the current orders are displayed
    Then all customers' orders should show with their details

  Scenario: No orders available
    Given there are zero orders in the system
    When the admin accesses the order history
    Then an indication of zero orders available should be presented

  Scenario: Database connection error
    Given a database connection error occurs
    When the admin accesses the order history
    Then the system should display the message "Unable to retrieve order history at this time."