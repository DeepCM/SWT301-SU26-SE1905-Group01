Feature: View Past Orders

  Scenario: User views their past orders successfully
    Given the customer is logged in
    And a "orders" with ID "TR10001" exists
    When the customer views their past orders
    Then the customer should be redirected to the "orderDetails.jsp" page
    And the "orders" with ID "TR10001" should exist

  Scenario: User receives a message indicating no orders exist
    Given the customer is logged in
    And a "orders" with ID "TR10001" does not exist
    When the customer views their past orders
    Then the customer should be redirected to the "orderDetails.jsp" page
    And the system should display the message "No orders exist"

  Scenario: User accesses the order history with an expired session
    Given the customer is not logged in
    When the customer views their past orders
    Then the customer should be redirected to the "login.jsp" page
    And the system should display the message "Session expired, please log in again"