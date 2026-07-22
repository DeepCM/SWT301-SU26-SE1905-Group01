Feature: User Authentication

  Scenario: Happy Path - User logs in with valid credentials
    Given the customer is logged in
    When the customer logs in with username "validUser@example.com" and password "validPassword"
    Then the customer should be redirected to the "user home" page

  Scenario: Negative Path - User tries to log in with an unregistered email
    Given the customer is not logged in
    When the customer logs in with username "unregistered@example.com" and password "anyPassword"
    Then the system should display the message "Email not found"

  Scenario: Boundary Case - User leaves the password field empty
    Given the customer is not logged in
    When the customer logs in with username "validUser@example.com" and password ""
    Then the system should display the message "Password is required"