Feature: Order Placement

  Scenario: Successful order placement with valid payment information
    Given the customer is logged in
    Given the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    Then the customer should be redirected to the "orderDetails" page
    Then the system should display the message "Your order has been placed successfully."

  Scenario: Order placement with invalid payment information
    Given the customer is logged in
    Given the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 0.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    Then the system should display the message "Invalid payment information. Please correct the details."

  Scenario: Order placement with out of stock product
    Given the customer is logged in
    Given the customer's cart contains 1 unit(s) of "MOTOROLA G32 Mobile"
    Given the "MOTOROLA G32 Mobile" with ID "P20230423084144" has "pquantity" of 0
    When the customer submits payment of 11999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    Then the system should display the message "The product 'MOTOROLA G32 Mobile' is out of stock."