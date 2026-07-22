Feature: Transaction Management

  Scenario: Successful payment submission
    Given the customer is logged in
    And the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    And the customer should be redirected to the "orderDetails" page
    And the system should display the message "Order placed successfully."

  Scenario: Invalid payment details
    Given the customer is logged in
    And the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    And the customer enters invalid credit card information
    Then the system should display the message "Please correct your payment details."

  Scenario: Payment processing timeout
    Given the customer is logged in
    And the customer's cart contains 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    And a timeout occurs during payment processing
    Then the system should display the message "Payment processing timed out. Please try again."