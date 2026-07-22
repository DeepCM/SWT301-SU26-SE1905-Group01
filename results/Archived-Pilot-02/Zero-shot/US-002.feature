Feature: User Registration

  Scenario: Happy Path - Successful account creation
    Given the guest is not logged in
    When the guest submits the registration form with email "user@example.com", password "Password123!", and confirmation "Password123!"
    Then the guest should be redirected to the "login" page
    Then the system should display the message "Your account has been created successfully."

  Scenario: Negative Path - Invalid email format
    Given the guest is not logged in
    When the guest submits the registration form with email "invalid-email", password "Password123!", and confirmation "Password123!"
    Then the system should display the message "Invalid email format."

  Scenario: Boundary Case - Password too short
    Given the guest is not logged in
    When the guest submits the registration form with email "user@example.com", password "short", and confirmation "short"
    Then the system should display the message "Password must be at least 8 characters long."