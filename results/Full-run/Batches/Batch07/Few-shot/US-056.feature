Feature: Order Placement

  Scenario: Place an order with items in the cart
    Given the customer is logged in
    Given the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    Then the customer should be redirected to the "orderDetails" page
    Then the system should display the message "Order placed successfully"

  Scenario: Payment fails when placing an order
    Given the customer is logged in
    Given the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    Then the system should display the message "Payment failed, please try again"

  Scenario: Attempt to place an order with an empty cart
    Given the customer is logged in
    Given the customer's cart is empty
    When the customer attempts to place an order
    Then the customer should be redirected to the "cartDetails" page
    Then the system should display the message "Your cart is empty"