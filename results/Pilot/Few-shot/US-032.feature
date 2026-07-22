Feature: User Profile Update

  Scenario: Successful update of personal details
    Given the customer is logged in
    Given I am on my profile page
    When the customer updates their name to "John Doe" and email to "john.doe@example.com"
    Then the customer should see a success message confirming my updates
    Then the customer should be redirected to the "userProfile" page

  Scenario: Attempt to submit with empty fields
    Given the customer is logged in
    Given I am on my profile page
    When the customer updates their name to "" and email to ""
    Then the customer should see an error message indicating that 'Fields cannot be empty.'

  Scenario: Attempt to update with an already registered email
    Given the customer is logged in
    Given I am on my profile page
    When the customer updates their email to "admin@gmail.com"
    Then the customer should see an error stating 'Email already in use.'