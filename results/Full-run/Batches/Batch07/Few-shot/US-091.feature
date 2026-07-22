Feature: Order Cancellation

  Scenario: Successfully canceling an order
    Given a customer is logged in
    Given a "order" with ID "TR10001" exists
    And the "order" with ID "TR10001" has "shipped" of 0
    When the customer cancels the "order" with ID "TR10001"
    Then the "order" with ID "TR10001" should not exist
    Then the customer should be redirected to the "userHome" page
    Then the system should display the message "Order successfully canceled."

  Scenario: Attempting to cancel a shipped order
    Given a customer is logged in
    Given a "order" with ID "TR10001" exists
    And the "order" with ID "TR10001" has "shipped" of 1
    When the customer attempts to cancel the "order" with ID "TR10001"
    Then the system should display the message "Cannot cancel an order that has already shipped."
    Then the customer should be redirected to the "userHome" page

  Scenario: Attempting to cancel a non-existent order
    Given a customer is logged in
    Given a "order" with ID "TR99999" does not exist
    When the customer attempts to cancel the "order" with ID "TR99999"
    Then the system should display the message "Invalid order ID."
    Then the customer should be redirected to the "userHome" page