# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: transactions
#      - Columns: transid, username, time, amount
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - User must be logged in to view order history.
#    - If the user has not placed any orders, a message should be displayed indicating "No order history available."
#    - If the user session expires while viewing order history, they should be redirected to the login page.

Feature: Order History Management
  As a registered user
  I want to view my order history
  So that I can keep track of my past purchases

  Scenario: View order history successfully
    Given I am logged in
    When I navigate to my order history
    Then I should see a list of my previous orders

  Scenario: No orders placed
    Given I am logged in
    And I have not placed any orders
    When I access my order history
    Then I should see a message saying "No order history available"

  Scenario: Session expiration while viewing order history
    Given I am logged in
    When my session expires while viewing order history
    And I try to refresh the page
    Then I should be redirected to the login page