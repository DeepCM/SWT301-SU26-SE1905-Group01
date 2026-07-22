Feature: Order Placement

  Scenario: Successful order placement
    Given the customer is logged in
    And the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "orders" with ID "TR10001"
    Then the transaction for "orders" with ID "TR10001" should be "successful"
    Then the customer should be redirected to the "orderDetails" page
    Then the system should display the message "Order placed successfully."

  Scenario: Invalid payment information
    Given the customer is logged in
    And the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 0.00 for "orders" with ID "TR10001"
    Then the system should display the message "Invalid payment information. Please correct the details."

  Scenario: Out of stock product in cart
    Given the customer is logged in
    And the customer's cart contains 1 unit(s) of "MOTOROLA G32 Mobile"
    And the "MOTOROLA G32 Mobile" with ID "P20230423084144" does not exist
    When the customer submits payment of 11999.00 for "orders" with ID "TR10001"
    Then the system should display the message "The product is out of stock."