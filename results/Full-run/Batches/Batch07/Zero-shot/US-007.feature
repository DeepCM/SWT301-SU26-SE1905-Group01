Feature: Order Checkout

  Scenario: Complete purchase successfully
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    Then the customer should be redirected to the "orderDetails.jsp" page
    Then the system should display the message "Order has been processed successfully."

  Scenario: Payment fails due to invalid card details
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    Then the system should display the message "Payment failed due to invalid card details."

  Scenario: Transaction exceeds credit limit
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer submits payment of 200000.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    Then the system should display the message "Insufficient funds."