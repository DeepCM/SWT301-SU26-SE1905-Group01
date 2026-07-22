# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: transactions
#      - Columns: transid, username, time, amount
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - User must be logged in to view order history (if user is not logged in, redirect to login.jsp).
#    - If the user has prior orders, display a list of orders.
#    - If the user has no prior orders, display a message indicating no orders exist.
#    - If there is a database failure, handle the error gracefully and display an appropriate message.

Feature: Order History

  Scenario: View order history with prior orders
    Given the customer is logged in
    And a user with prior orders exists
    When the customer navigates to order history
    Then the customer should see a list of their past orders

  Scenario: View order history with no prior orders
    Given the customer is logged in
    And a user with no prior orders exists
    When the customer views order history
    Then the system should display the message "No orders exist"

  Scenario: Attempt to view more orders than available
    Given the customer is logged in
    And a user with prior orders exists
    When the customer attempts to view more orders than available
    Then only the available number of orders is displayed