Feature: User Registration

  Scenario: Happy Path - Successful Registration
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "Password123", and confirmation "Password123"
    Then the system should display the message "Registration successful. Please check your email to confirm your account."
    Then the guest should be redirected to the "home" page

  Scenario: Negative Path - Email Already Registered
    Given a "guest" with ID "existing_user" exists
    Given the guest is not logged in
    When the guest submits the registration form with email "existing_user@example.com", password "Password123", and confirmation "Password123"
    Then the system should display the message "Email already registered."
    Then the guest should be redirected to the "registration" page

  Scenario: Boundary Case - Missing Password
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "", and confirmation ""
    Then the system should display the message "Password is required."
    Then the guest should be redirected to the "registration" page