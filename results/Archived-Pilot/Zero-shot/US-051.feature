Feature: User Registration

  Scenario: Happy Path
    Given valid registration information
    When I register
    Then I should see a confirmation message
    And the user should be created in the database with status code 201

  Scenario: Negative Path
    Given an already registered email
    When I register
    Then I should see an error message
    And the user should not be created in the database with status code 409

  Scenario: Boundary Case
    Given missing password
    When I attempt to register
    Then I should see a field validation error
    And the user should not be created in the database with status code 400