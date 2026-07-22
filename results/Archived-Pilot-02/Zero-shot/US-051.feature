Feature: User Registration

  Scenario: Happy Path - Successful Registration
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "Password123", and confirmation "Password123"
    Then the system should display the message "Registration successful. Please check your email for confirmation."

  Scenario: Negative Path - Email Already Registered
    Given the guest is not logged in
    Given a "user" with ID "1" exists
    When the guest submits the registration form with email "existing@example.com", password "Password123", and confirmation "Password123"
    Then the system should display the message "Email already registered."

  Scenario: Boundary Case - Missing Password
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "", and confirmation ""
    Then the system should display the message "Password is required."