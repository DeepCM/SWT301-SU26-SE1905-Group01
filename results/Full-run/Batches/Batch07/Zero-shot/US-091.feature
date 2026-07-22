Feature: Order Cancellation

  Scenario: Successfully cancel an order
    Given a customer is logged in
    Given a "orders" with ID "TR10001" exists
    When the customer submits payment of 125999.00 for "orders" with ID "TR10001"
    Then the transaction for "orders" with ID "TR10001" should be "successful"
    When the customer chooses to cancel the order with ID "TR10001"
    Then the order with ID "TR10001" should not exist
    Then the customer should be redirected to the "userHome" page
    Then the system should display the message "Order successfully canceled."

  Scenario: Attempt to cancel a shipped order
    Given a customer is logged in
    Given a "orders" with ID "TR10001" exists
    Given the "orders" with ID "TR10001" has "shipped" of 1
    When the customer chooses to cancel the order with ID "TR10001"
    Then the system should display the message "Cannot cancel an order that has already shipped."

  Scenario: Attempt to cancel a non-existent order
    Given a customer is logged in
    Given a "orders" with ID "TR99999" does not exist
    When the customer chooses to cancel the order with ID "TR99999"
    Then the system should display the message "Invalid order."