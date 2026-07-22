# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: usercart
#      - Columns: username, prodid, quantity
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: product
#      - Columns: pid, pname, pquantity
#    - Table: transactions
#      - Columns: transid, username, time, amount
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For placing an order, the user must be logged in and have items in their cart.
#    - If payment information is invalid, the user should be redirected to the payment page with an error message.
#    - If a product in the cart is out of stock, the user should receive a message about the stock issue.
# 
# Derived scenarios:
# - Happy Path: Valid payment information leads to successful order placement.
# - Negative Path: Invalid payment information leads to an error message.
# - Boundary Case: Attempting to order an out-of-stock product leads to a stock issue message.

Feature: Order Placement
  As a registered user
  I want to place an order for the items in my cart
  So that I can purchase them

  Background:
    Given the customer is logged in
    And the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"

  Scenario: Successful order placement with valid payment information
    When the customer submits payment of 125999.00 for "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    Then the transaction for "APPLE iPhone 13 Pro (Graphite, 512 GB)" with ID "TR10001" should be "successful"
    And the "orders" with ID "TR10001" should exist

  Scenario: Order placement with invalid payment information
    When the customer submits payment of 0.00 for "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    Then the system should display the message "Invalid payment information. Please correct the details."
    And the customer should be redirected to the "payment" page

  Scenario: Order placement with out-of-stock product
    Given the customer's cart contains 1 unit of "MOTOROLA G32 Mobile"
    And the "MOTOROLA G32 Mobile" with ID "P20230423084144" has "pquantity" of 0
    When the customer submits payment of 11999.00 for "MOTOROLA G32 Mobile"
    Then the system should display the message "The product MOTOROLA G32 Mobile is out of stock."
    And the customer should be redirected to the "cartDetails" page