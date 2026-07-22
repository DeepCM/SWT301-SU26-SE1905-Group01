Feature: User Registration

  Scenario: Successful registration
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "Password123", and confirmation "Password123"
    Then the system should display the message "Registration successful."
    Then the guest should be redirected to the "home" page

  Scenario: Registration with already registered email
    Given the guest is not logged in
    Given a "user" with ID "1" exists
    When the guest submits the registration form with email "existing@example.com", password "Password123", and confirmation "Password123"
    Then the system should display the message "Email already registered."

  Scenario: Registration with password mismatch
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "Password123", and confirmation "Password456"
    Then the system should display the message "Password not matching!"

  Scenario: Registration with empty fields
    Given the guest is not logged in
    When the guest submits the registration form with email "", password "", and confirmation ""
    Then the system should display the message "Email is required."
    Then the system should display the message "Password is required."
    Then the system should display the message "Confirmation password is required."