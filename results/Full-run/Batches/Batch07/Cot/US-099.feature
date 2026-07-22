# Thought Process
# The impacted database tables for this user story are:
# 1) orders: orderid, prodid, quantity, amount, shipped
# 2) transactions: transid, username, time, amount
# 3) usercart: username, prodid, quantity
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) For the OrderServlet.java:
#    - Routes to: login.jsp if (userName == null || password == null)
# 2) For the payment process:
#    - If payment authorization fails, the user should be informed of the failed transaction.
# 3) If the product is out of stock, the order should not be placed, and the user should be informed.
# 
# The scenarios derived from this analysis are:
# 1) Happy Path: User successfully places an order and receives confirmation.
# 2) Negative Path: User fails to place an order due to payment issues.
# 3) Boundary Case: User attempts to place an order with invalid payment details.

Feature: Order Confirmation
  As a registered user
  I want to receive confirmation of my order after it is placed
  So that I know my order was successful

  Background:
    Given the customer is logged in
    And the customer's cart contains 1 unit of "APPLE iPhone 13 Pro (Graphite, 512 GB)"

  Scenario: User receives order confirmation after successful payment
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    And the customer should be redirected to the "orderDetails.jsp" page
    And the system should display the message "Your order has been placed successfully."

  Scenario: User is informed of failed transaction due to payment issues
    Given the customer has insufficient payment authorization
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    And the system should display the message "Transaction failed due to insufficient payment authorization."

  Scenario: User tries to place an order with invalid payment details
    Given the customer has invalid payment details
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    And the system should display the message "Transaction failed due to invalid payment details."