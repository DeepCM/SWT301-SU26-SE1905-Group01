Feature: Order History

  Scenario: View order history with existing orders
    Given the customer is logged in
    When the customer accesses their order history
    Then the customer should be redirected to the "orderDetails" page
    And the system should display the message "Here is your order history."

  Scenario: View order history with no previous orders
    Given the customer is logged in
    And the "orders" with ID "customer@example.com" does not exist
    When the customer accesses their order history
    Then the customer should be redirected to the "orderDetails" page
    And the system should display the message "Your order history is empty."

  Scenario: Attempt to view order history without authentication
    Given the customer is not logged in
    When the customer accesses their order history
    Then the customer should be redirected to the "login" page
    And the system should display the message "Please log in to view your order history."