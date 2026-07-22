Feature: User Authentication - Update Personal Details

  Scenario: Happy Path
    Given the customer is logged in
    Given the customer is on my profile page
    When the customer edits my information and submits
    Then the customer should see a success message confirming my updates.

  Scenario: Negative Path
    Given the customer is logged in
    Given the customer is on my profile page
    When the customer tries to submit with empty fields
    Then the customer should see an error message indicating that 'Fields cannot be empty.'.

  Scenario: Boundary Case
    Given the customer is logged in
    Given the customer is on my profile page
    When the customer attempts to update to an already existing email
    Then the customer should see an error stating 'Email already in use.'