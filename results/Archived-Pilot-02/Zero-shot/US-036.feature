Feature: User Authentication

  Scenario: Successful login with valid credentials
    Given the customer is logged in
    When the customer logs in with username "validUser@example.com" and password "validPassword"
    Then the customer should be redirected to the "dashboard" page

  Scenario: Unsuccessful login with incorrect password
    Given the customer is not logged in
    When the customer logs in with username "validUser@example.com" and password "invalidPassword"
    Then the system should display the message "Invalid credentials"
    Then the HTTP response code should be 401

  Scenario: Unsuccessful login with unregistered email
    Given the customer is not logged in
    When the customer logs in with username "unregisteredUser@example.com" and password "anyPassword"
    Then the system should display the message "Invalid credentials"
    Then the HTTP response code should be 401

  Scenario: Unsuccessful login with empty password
    Given the customer is not logged in
    When the customer logs in with username "validUser@example.com" and password ""
    Then the system should display the message "Password cannot be blank"
    Then the HTTP response code should be 400