# Thought Process
# The impacted database tables for this user story are:
# 1) orders - relevant columns: orderid, prodid, quantity, amount, shipped
# 2) transactions - relevant columns: transid, username, time, amount
# 3) user - relevant columns: email, name, mobile, address, pincode, password
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) If the user is not logged in, they should be redirected to login.jsp when trying to access order history.
# 2) If the user has no orders, an appropriate message should be displayed indicating that the order history is empty.
# 3) If the user has at least one order, they should see a list of their past orders.

Feature: Order History
  As a user, I want to view my order history so that I can keep track of my past purchases.

  Background:
    Given the user is logged in
    And a "order" with ID "TR10001" exists

  Scenario: View order history with existing orders
    When the user accesses their order history
    Then the user should be redirected to the "orderDetails.jsp" page
    And the user should see a list of their past orders

  Scenario: View order history with no previous orders
    Given the user has no orders
    When the user accesses their order history
    Then the user should be redirected to the "orderDetails.jsp" page
    And the system should display the message "Your order history is empty."

  Scenario: Access order history without authentication
    Given the user is not logged in
    When the user accesses their order history
    Then the user should be redirected to the "login.jsp" page
    And the system should display the message "Please log in to view your order history."