Feature: User Authentication

  Scenario: Happy Path - Successful login
    Given the customer is logged in
    When the customer logs in with username "valid_email@example.com" and password "valid_password"
    Then the customer should be redirected to the "account" page

  Scenario: Negative Path - Incorrect password
    Given the customer is not logged in
    When the customer logs in with username "valid_email@example.com" and password "invalid_password"
    Then the system should display the message "Invalid credentials"

  Scenario: Boundary Case - Empty password
    Given the customer is not logged in
    When the customer logs in with username "valid_email@example.com" and password ""
    Then the system should display the message "Password cannot be blank"