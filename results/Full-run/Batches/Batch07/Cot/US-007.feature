# Thought Process
# The impacted database tables from the schema are:
# 1) orders: Columns - orderid, prodid, quantity, amount, shipped
# 2) transactions: Columns - transid, username, time, amount
# 3) usercart: Columns - username, prodid, quantity
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) For OrderServlet.java:
#    - Routes to: login.jsp if (userName == null || password == null)
# 
# 2) Payment scenarios:
#    - Happy Path: Valid payment details should process the order and display a confirmation message.
#    - Negative Path: Incorrect card information should display an error message for payment failure.
#    - Boundary Case: Exceeding credit limit should alert the user of insufficient funds.
# 
# The scenarios will be derived from the user story and the identified conditions.

Feature: Order Checkout
  As a customer
  I want to complete my purchase
  So that I can receive my ordered products

  Background:
    Given the customer is logged in
    And the customer's cart contains 1 unit of "APPLE iPhone 13 Pro (Graphite, 512 GB)"

  Scenario: Successful order submission with valid payment details
    Given the customer enters valid payment details
    When the customer submits the order
    Then the system should display the message "Order has been successfully processed."
    And the transaction for "APPLE iPhone 13 Pro (Graphite, 512 GB)" with ID "TR10001" should be "successful"

  Scenario: Payment failure due to incorrect card information
    Given the customer enters incorrect card information
    When the customer attempts to submit the order
    Then the system should display the message "Payment failed due to invalid card details."

  Scenario: Payment failure due to exceeding credit limit
    Given the customer attempts a transaction that exceeds their credit limit
    When the customer submits the order
    Then the system should display the message "Insufficient funds for this transaction."