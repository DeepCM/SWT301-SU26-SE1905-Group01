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
#    - For placing an order, the user must be logged in and have items in their cart.
#    - If the payment method is invalid, the user should see an error message.
#    - If the cart is empty when trying to place an order, a warning should be displayed.
# 
# Derived scenarios:
# - Happy Path: User confirms order details and initiates payment successfully.
# - Negative Path: User's payment method is declined, and an error message is displayed.
# - Boundary Case: User attempts to place an order with an empty cart, and a warning is shown.

Feature: Order Placement
  Scenario: Successfully place an order
    Given the customer is logged in
    And the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer confirms the order details
    And the customer submits payment of 125999.00 for "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    Then the order is successfully placed
    And the customer should be redirected to the "orderDetails.jsp" page

  Scenario: Payment method is invalid
    Given the customer is logged in
    And the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer confirms the order details
    And the customer submits payment of 125999.00 for "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    Then the system should display the message "Payment method declined"

  Scenario: Attempt to place an order with an empty cart
    Given the customer is logged in
    And the customer's cart is empty
    When the customer attempts to place an order
    Then a warning is shown
    And the customer should be redirected to the "cartDetails.jsp" page