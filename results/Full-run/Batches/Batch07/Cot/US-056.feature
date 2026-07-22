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
#    - For placing an order, the system checks if the user is logged in and if the cart is not empty.
#    - If the payment fails, the user should be redirected to a payment failure message.
#    - If the cart is empty, the user should receive a notification that the cart is empty.
# 
# Derived scenarios:
# - Happy Path: User has items in the cart and successfully places an order.
# - Negative Path: User attempts to place an order with invalid payment information.
# - Boundary Case: User attempts to place an order with an empty cart.

Feature: Order Placement
  Scenario: Place an order with items in the cart
    Given the customer is logged in
    And the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    And the customer should be redirected to the "orderDetails.jsp" page
    And the system should display the message "Order placed successfully."

  Scenario: Attempt to place an order with invalid payment information
    Given the customer is logged in
    And the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    And the system should display the message "Payment failed. Please check your payment information."

  Scenario: Attempt to place an order with an empty cart
    Given the customer is logged in
    And the customer's cart is empty
    When the customer attempts to place an order
    Then the customer should be redirected to the "cartDetails.jsp" page
    And the system should display the message "Your cart is empty. Please add items to your cart before placing an order."