Feature: User Registration

  Scenario: Happy Path
    Given I am on the registration page
    When I fill in valid details and submit the form
    Then I should see a success message
    And the user account should be created in the database with a unique email

  Scenario: Negative Path
    Given I am on the registration page
    When I fill in a registered email and submit
    Then I should see an 'Email already in use' message
    And the user account should not be created in the database

  Scenario: Boundary Case
    Given I am on the registration page
    When I submit the form with empty required fields
    Then I should see a message prompting me to fill in all fields
    And the user account should not be created in the database