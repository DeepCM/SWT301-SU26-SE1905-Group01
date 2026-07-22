Feature: User Authentication

  Scenario: Happy Path - User logs in with valid credentials
    Given the customer is registered with email "user@example.com" and password "validPassword"
    When the customer logs in with username "user@example.com" and password "validPassword"
    Then the customer should be redirected to the "profile" page

  Scenario: Negative Path - User enters incorrect credentials
    Given the customer is registered with email "user@example.com" and password "validPassword"
    When the customer logs in with username "user@example.com" and password "invalidPassword"
    Then the system should display the message "Invalid credentials"

  Scenario: Boundary Case - User leaves the password field empty
    Given the customer is registered with email "user@example.com" and password "validPassword"
    When the customer logs in with username "user@example.com" and password ""
    Then the system should display the message "Password cannot be empty"