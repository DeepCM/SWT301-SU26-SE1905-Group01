Feature: User Registration

  Scenario: Happy Path
    Given the guest is not logged in
    Given I am on the registration page
    When the guest submits the registration form with email "valid@example.com", password "ValidPass123", and confirmation "ValidPass123"
    Then the system should display the message "Registration successful."
    Then the guest should be redirected to the "login" page

  Scenario: Negative Path
    Given the guest is not logged in
    Given I am on the registration page
    Given a "user" with ID "existing_user@example.com" exists
    When the guest submits the registration form with email "existing_user@example.com", password "ValidPass123", and confirmation "ValidPass123"
    Then the system should display the message "Email already in use."

  Scenario: Boundary Case
    Given the guest is not logged in
    Given I am on the registration page
    When the guest submits the registration form with email "", password "", and confirmation ""
    Then the system should display the message "Please fill in all fields."