Feature: Order Cancellation

  Scenario: Happy Path
    Given a user has an order that can be canceled
    When they choose to cancel it
    Then the order status is updated to "canceled" in the database
    And the HTTP response code is 200

  Scenario: Negative Path
    Given a user tries to cancel a shipped order
    When they attempt this
    Then an error message "Order has already shipped and cannot be canceled" is displayed
    And the HTTP response code is 400

  Scenario: Boundary Case
    Given a user tries to cancel an order that does not exist
    When they attempt this
    Then an error message "Invalid order ID" is shown
    And the HTTP response code is 404