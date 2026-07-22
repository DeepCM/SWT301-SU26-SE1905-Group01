Feature: Order Confirmation

  Scenario: User receives order confirmation after successful payment
    Given the customer is logged in
    Given the customer's cart contains 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    Then the customer should be redirected to the "orderDetails" page
    Then the system should display the message "Your order has been placed successfully. A confirmation email has been sent."

  Scenario: User is informed of failed transaction due to insufficient payment authorization
    Given the customer is logged in
    Given the customer's cart contains 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    Then the system should display the message "Transaction failed due to insufficient payment authorization."

  Scenario: User tries to place an order for an out-of-stock product
    Given the customer is logged in
    Given the customer's cart contains 1 unit(s) of "MOTOROLA G32 Mobile"
    When the customer submits payment of 11999.00 for "order" with ID "TR10002"
    Then the transaction for "order" with ID "TR10002" should be "failed"
    Then the system should display the message "Transaction failed due to out-of-stock product." 

  Scenario: User tries to place an order with invalid payment details
    Given the customer is logged in
    Given the customer's cart contains 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    Then the system should display the message "Transaction failed due to invalid payment details."