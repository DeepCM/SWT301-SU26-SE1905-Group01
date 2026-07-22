Feature: User Registration

  Scenario: Successful registration
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "Password123", and confirmation "Password123"
    Then the system should display the message "Registration complete"
    Then the guest should be redirected to the "login" page

  Scenario: Registration with already registered email
    Given the guest is not logged in
    Given a "user" with ID "1" exists
    When the guest submits the registration form with email "existing@example.com", password "Password123", and confirmation "Password123"
    Then the system should display the message "Email is already registered"
    Then the guest should be redirected to the "registration" page

  Scenario: Registration with empty fields
    Given the guest is not logged in
    When the guest submits the registration form with email "", password "", and confirmation ""
    Then the system should display the message "Fields cannot be empty"
    Then the guest should be redirected to the "registration" page