Feature: User Authentication

  Scenario: Happy Path - Successful Login
    Given the customer is not logged in
    When the customer logs in with username "registered_user@example.com" and password "valid_password"
    Then the customer should be redirected to the "user home" page

  Scenario: Negative Path - Unregistered Email
    Given the customer is not logged in
    When the customer logs in with username "unregistered_user@example.com" and password "any_password"
    Then the system should display the message "Email not found"

  Scenario: Boundary Case - Empty Password
    Given the customer is not logged in
    When the customer logs in with username "registered_user@example.com" and password ""
    Then the system should display the message "Password is required"