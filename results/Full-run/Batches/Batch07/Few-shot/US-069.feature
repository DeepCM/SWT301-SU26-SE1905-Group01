Feature: Order History

  Scenario: View past orders as a logged-in user
    Given the customer is logged in
    When the customer accesses order history
    Then past orders are displayed
    Then the customer should be redirected to the "orderDetails" page

  Scenario: No orders available for the logged-in user
    Given the customer is logged in
    And the customer has no orders
    When the customer accesses order history
    Then the system should display the message "No orders available"

  Scenario: Access order history while logged out
    Given the customer is not logged in
    When the customer requests order history
    Then the customer should be redirected to the "login" page
    Then the system should display the message "Please log in to view your order history"