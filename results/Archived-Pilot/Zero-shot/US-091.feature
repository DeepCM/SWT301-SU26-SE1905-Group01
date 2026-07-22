Feature: Order Cancellation

  Scenario: Happy Path
    Given a user has an order that can be canceled
    When they choose to cancel it
    Then the order is successfully canceled
    And the database reflects the order status as "canceled"
    And the HTTP response code is 200

  Scenario: Negative Path
    Given a user tries to cancel a shipped order
    When they attempt this
    Then an error message is displayed
    And the database status remains unchanged
    And the HTTP response code is 400

  Scenario: Boundary Case
    Given a user tries to cancel an order that does not exist
    When they attempt this
    Then an error message indicating the order is invalid is shown
    And the database status remains unchanged
    And the HTTP response code is 404