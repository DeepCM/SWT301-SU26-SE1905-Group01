Feature: Order Placement

  Scenario: Happy Path - Place an order with valid payment details
    Given the customer is logged in
    Given the customer's "cart" contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    Then the system should display the message "Order placed successfully."

  Scenario: Negative Path - Place an order with invalid payment details
    Given the customer is logged in
    Given the customer's "cart" contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 0.00 for "order" with ID "TR10001"
    Then the system should display the message "Payment failed. Please check your payment details."

  Scenario: Boundary Case - Attempt to checkout with an empty cart
    Given the customer is logged in
    Given the customer's "cart" is empty
    When the customer attempts to checkout
    Then the system should display the message "Your cart is empty."