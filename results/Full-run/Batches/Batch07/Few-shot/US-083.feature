Feature: Order History

  Scenario: View order history with prior orders
    Given the customer is logged in
    And the customer has orders
    When the customer navigates to orderDetails
    Then the customer should be redirected to the "orderDetails" page
    And the system should display the message "Here is your order history."

  Scenario: View order history with no prior orders
    Given the customer is logged in
    And the customer has no orders
    When the customer navigates to orderDetails
    Then the customer should be redirected to the "orderDetails" page
    And the system should display the message "No orders exist."

  Scenario: View order history exceeding available orders
    Given the customer is logged in
    And the customer has orders
    When the customer attempts to view more orders than available
    Then the customer should be redirected to the "orderDetails" page
    And the system should display the message "Displaying available orders."