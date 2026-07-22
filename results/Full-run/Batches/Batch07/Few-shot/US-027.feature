Feature: Order History

  Scenario: View order history as a registered user
    Given the customer is logged in
    When the customer navigates to the orderDetails page
    Then the customer should see a list of their previous orders

  Scenario: No order history available
    Given the customer is logged in
    And the customer has not placed any orders
    When the customer navigates to the orderDetails page
    Then the system should display the message "No order history available"

  Scenario: Session expiration while viewing order history
    Given the customer is logged in
    When the customer refreshes the orderDetails page
    Then the customer should be redirected to the login page