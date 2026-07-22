# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: transactions
#      - Columns: transid, username, time, amount
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - User must be logged in to view order history (check for user session).
#    - If the user has previous orders, display a list of past orders.
#    - If the user has no previous orders, inform them that they have not placed any orders.
#    - In case of network issues, display an error message indicating the inability to fetch data.

Feature: Order History

  Scenario: View order history with previous orders
    Given the customer is logged in
    And the customer has previous orders
    When the customer navigates to order history
    Then the customer should see a list of their past orders

  Scenario: View order history with no previous orders
    Given the customer is logged in
    And the customer has no previous orders
    When the customer checks their order history
    Then the customer should be informed that they have not placed any orders

  Scenario: View order history during network disruption
    Given the customer is logged in
    When there is a network disruption
    And the customer tries to access their order history
    Then the customer should see an error message indicating the inability to fetch data