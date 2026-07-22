Feature: Order History

  Scenario: View past orders as a logged-in user
    Given the customer is logged in
    When the customer accesses order history
    Then past orders are displayed

  Scenario: No orders available
    Given the customer is logged in
    And the customer has no orders
    When the customer accesses order history
    Then the system shows a no orders message

  Scenario: Access order history while logged out
    Given the customer is not logged in
    When the customer requests order history
    Then they are prompted to log in