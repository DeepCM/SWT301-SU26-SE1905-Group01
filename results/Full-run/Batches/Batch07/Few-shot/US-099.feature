Feature: Order Confirmation

  Scenario: User receives order confirmation after successful payment
    Given the customer is logged in
    Given the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 251998.00 for "orders" with ID "TR10001"
    Then the transaction for "orders" with ID "TR10001" should be "successful"
    Then the customer should be redirected to the "orderDetails" page
    Then the system should display the message "Your order has been placed successfully. A confirmation email has been sent."

  Scenario: User is informed of failed transaction due to insufficient payment authorization
    Given the customer is logged in
    Given the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 251998.00 for "orders" with ID "TR10001"
    Then the transaction for "orders" with ID "TR10001" should be "failed"
    Then the system should display the message "Transaction failed due to insufficient payment authorization."

  Scenario: User tries to place an order for an out-of-stock product
    Given the customer is logged in
    Given the customer's cart contains 1 unit of "MOTOROLA G32 Mobile"
    Given the "MOTOROLA G32 Mobile" with ID "P20230423084144" does not exist
    When the customer submits payment of 11999.00 for "orders" with ID "TR10001"
    Then the transaction for "orders" with ID "TR10001" should be "failed"
    Then the system should display the message "Order cannot be placed as the product is out of stock."