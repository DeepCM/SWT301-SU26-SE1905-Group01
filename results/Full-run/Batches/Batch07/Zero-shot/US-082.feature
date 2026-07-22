Feature: Order Placement

  Scenario: Place an order successfully
    Given a customer is logged in
    And the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    And the customer should be redirected to the "orderDetails" page

  Scenario: Attempt to place an order with invalid payment details
    Given a customer is logged in
    And the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 0.00 for "order" with ID "TR10001"
    Then the system should display the message "Invalid payment details"

  Scenario: Attempt to place an order with an empty cart
    Given a customer is logged in
    And the customer's cart is empty
    When the customer submits payment of 0.00 for "order" with ID "TR10001"
    Then the system should display the message "Your cart is empty"