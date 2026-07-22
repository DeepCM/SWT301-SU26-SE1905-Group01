Feature: User Authentication

  Scenario: Happy Path - Successful Login
    Given the customer is logged in
    When the customer logs in with username "valid@example.com" and password "validPassword"
    Then the customer should be redirected to the "account dashboard" page

  Scenario: Negative Path - Incorrect Password
    Given the customer is not logged in
    When the customer logs in with username "valid@example.com" and password "invalidPassword"
    Then the system should display the message "Invalid credentials"

  Scenario: Boundary Case - Empty Fields
    Given the customer is not logged in
    When the customer logs in with username "" and password ""
    Then the system should display the message "Please fill in the required fields"