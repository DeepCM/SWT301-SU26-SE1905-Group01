Feature: Transaction Management

  Scenario: Successful payment submission
    Given the customer is logged in
    And the customer's cart contains 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    Then the customer should be redirected to the "orderDetails" page
    Then the system should display the message "Order confirmed successfully."

  Scenario: Invalid payment details
    Given the customer is logged in
    And the customer's cart contains 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 0.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    Then the system should display the message "Invalid payment details. Please correct your information."

  Scenario: Payment processing timeout
    Given the customer is logged in
    And the customer's cart contains 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "pending"
    Then the system should display the message "Payment processing timeout. Please try again."