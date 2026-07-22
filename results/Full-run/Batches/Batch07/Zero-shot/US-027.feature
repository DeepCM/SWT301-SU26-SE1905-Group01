Feature: Order History

  Scenario: View order history as a registered user
    Given the customer is logged in
    When the customer navigates to the orderDetails page
    Then the customer should see a list of my previous orders

  Scenario: No orders placed
    Given the customer is logged in
    And the customer has not placed any orders
    When the customer accesses the orderDetails page
    Then the system should display the message "No order history available"

  Scenario: Session expiration while viewing order history
    Given the customer is logged in
    When the customer navigates to the orderDetails page
    And the customer’s session expires
    When the customer tries to refresh the page
    Then the customer should be redirected to the login page