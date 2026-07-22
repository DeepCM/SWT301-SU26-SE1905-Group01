Feature: Viewing Order History

  Scenario: Happy Path
    Given the user has legitimate orders
    When the user requests to view order statuses
    Then the user should see the current status of each order with HTTP response code 200

  Scenario: Negative Path
    Given the user has no orders to view
    When the user accesses order history
    Then a message indicating no orders are found should appear with HTTP response code 404

  Scenario: Boundary Case
    Given a server error occurs while retrieving order statuses
    When the user attempts to check status
    Then an error message should inform them with HTTP response code 500