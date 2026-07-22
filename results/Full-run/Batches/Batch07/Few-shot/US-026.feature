Feature: Order Checkout

  Scenario: Successful order placement with items in cart
    Given the customer is logged in
    Given the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    Then the system should display the message "Order placed successfully"
    Then the customer should be redirected to the "orderDetails" page

  Scenario: Payment failure due to invalid payment details
    Given the customer is logged in
    Given the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    Then the system should display the message "Payment failed due to invalid details"

  Scenario: Attempt to checkout with an empty cart
    Given the customer is logged in
    Given the customer's cart is empty
    When the customer attempts to checkout
    Then the system should display the message "Your cart is empty"