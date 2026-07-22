Feature: User Authentication & Registration

  Scenario: Happy Path
    Given the user has an existing account
    And the user enters valid credentials
    When they submit the login form
    Then they should be redirected to their account dashboard
    And the HTTP response code should be 200

  Scenario: Negative Path
    Given the user has an existing account
    And the user enters an incorrect password
    When they submit the login form
    Then an error message should be displayed
    And the HTTP response code should be 401

  Scenario: Boundary Case
    Given the user has an existing account
    And the user leaves both fields empty
    When they attempt to submit the form
    Then an error should prompt them to fill in the required fields
    And the HTTP response code should be 400