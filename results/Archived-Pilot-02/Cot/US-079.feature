Feature: User Authentication

  Scenario: Happy Path - Successful login
    Given the customer is logged in
    When the customer logs in with username "validUser" and password "validPassword"
    Then the customer should be redirected to the "dashboard" page

  Scenario: Negative Path - Invalid credentials
    Given the customer is not logged in
    When the customer logs in with username "invalidUser" and password "invalidPassword"
    Then the system should display the message "Invalid credentials"

  Scenario: Boundary Case - Empty fields
    Given the customer is not logged in
    When the customer logs in with username "" and password ""
    Then the system should display the message "Please enter your username and password"