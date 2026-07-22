Feature: Viewing Order History

  Scenario: Happy Path
    Given the user has legitimate orders
    When the user requests to view order statuses
    Then the user should see the current status of each order
    And the HTTP response code should be 200

  Scenario: Negative Path
    Given there are no orders to view
    When the user accesses order history
    Then a message indicating no orders are found should appear
    And the HTTP response code should be 404

  Scenario: Boundary Case
    Given a server error occurs while retrieving order statuses
    When the user attempts to check status
    Then an error message should inform them
    And the HTTP response code should be 500