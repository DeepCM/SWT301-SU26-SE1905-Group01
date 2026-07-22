# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: usercart
#      - Columns: username, prodid, quantity
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: transactions
#      - Columns: transid, username, time, amount
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For placing an order, the user must have items in their cart.
#    - If the user has invalid payment details, they will be redirected to an error message.
#    - If the cart is empty, the system should display a message indicating that the cart is empty.
#    - If stock levels are updated mid-checkout, an appropriate notification should be displayed.

Feature: Order Placement

  Scenario: Successful order placement
    Given a customer is logged in
    And the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "APPLE iPhone 13 Pro (Graphite, 512 GB)" with ID "TR10001"
    Then the transaction for "APPLE iPhone 13 Pro (Graphite, 512 GB)" with ID "TR10001" should be "successful"
    And the customer should be redirected to the "orderDetails.jsp" page

  Scenario: Order placement with invalid payment details
    Given a customer is logged in
    And the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 0.00 for "APPLE iPhone 13 Pro (Graphite, 512 GB)" with ID "TR10001"
    Then the system should display the message "Invalid payment details"

  Scenario: Order placement with an empty cart
    Given a customer is logged in
    And the customer's cart is empty
    When the customer tries to place an order
    Then the system should display the message "Your cart is empty"

  Scenario: Order placement with stock levels updated mid-checkout
    Given a customer is logged in
    And the customer's cart contains 1 unit of "MOTOROLA G32 Mobile"
    When the stock level for "MOTOROLA G32 Mobile" is updated to 0
    And the customer tries to place an order
    Then the system should display the message "Stock levels have changed, please review your cart"