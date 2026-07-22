Feature: Order Cancellation

  Scenario: Successfully cancel an order
    Given a user has an order that can be canceled
    When they choose to cancel it
    Then the order is successfully canceled
    And the order status is updated to "canceled"
    And the database reflects the order as canceled

  Scenario: Attempt to cancel a shipped order
    Given a user tries to cancel a shipped order
    When they attempt this
    Then an error message is displayed
    And the order status remains "shipped"
    And the database reflects the order status as "shipped"

  Scenario: Attempt to cancel a non-existent order
    Given a user tries to cancel an order that does not exist
    When they attempt this
    Then an error message indicating the order is invalid is shown
    And no changes are made to the database