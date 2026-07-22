Feature: User Authentication

  Scenario: User logs in with valid credentials
    Given the user is on the login page
    When the user logs in with username "registered_user@example.com" and password "valid_password"
    Then the user should be redirected to the "userHome" page

  Scenario: User tries to log in with an unregistered email
    Given the user is on the login page
    When the user logs in with username "unregistered_user@example.com" and password "any_password"
    Then the system should display the message "Email not found"

  Scenario: User leaves the password field empty
    Given the user is on the login page
    When the user logs in with username "registered_user@example.com" and password ""
    Then the system should display the message "Password is required"