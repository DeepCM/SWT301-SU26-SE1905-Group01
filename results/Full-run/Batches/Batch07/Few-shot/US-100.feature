Feature: View Past Orders

  Scenario: User views their past orders successfully
    Given the customer is logged in
    And a "orders" with ID "TR10001" exists
    When the customer navigates to the order details page
    Then the customer should be redirected to the "orderDetails" page
    And the "orders" with ID "TR10001" should exist

  Scenario: User receives a message indicating no orders exist
    Given the customer is logged in
    And a "orders" with ID "TR10001" does not exist
    When the customer navigates to the order details page
    Then the customer should be redirected to the "orderDetails" page
    And the system should display the message "No orders found."

  Scenario: User accesses the order history with an expired session
    Given the customer is not logged in
    When the customer navigates to the order details page
    Then the customer should be redirected to the "login" page
    And the system should display the message "Session expired. Please log in again."