Feature: Order Placement

  Scenario: Successful order placement
    Given a customer is logged in
    Given the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    Then the customer should be redirected to the "orderDetails" page
    Then the system should display the message "Order placed successfully."

  Scenario: Order placement with invalid payment details
    Given a customer is logged in
    Given the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the system should display the message "Payment method failed."

  Scenario: Order placement with an empty cart
    Given a customer is logged in
    Given the customer's cart is empty
    When the customer submits payment of 0.00 for "order" with ID "TR10001"
    Then the system should display the message "Your cart is empty. Please add items to your cart before checking out."