Feature: Order Placement

  Scenario: Successfully placing an order
    Given the customer is logged in
    Given the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    Then the customer should be redirected to the "orderDetails" page

  Scenario: Payment method is invalid
    Given the customer is logged in
    Given the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "declined"
    Then the system should display the message "Payment method is invalid"

  Scenario: Attempting to place an order with an empty cart
    Given the customer is logged in
    Given the customer's cart is empty
    When the customer submits the order
    Then the system should display the message "Your cart is empty. Please add items to your cart before placing an order."