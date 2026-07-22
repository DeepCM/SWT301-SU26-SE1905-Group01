Feature: User Registration

  Scenario: Successful account creation
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@example.com", password "SecurePass123", and confirmation "SecurePass123"
    Then the guest should be redirected to the "login" page
    Then the system should display the message "Account created successfully."

  Scenario: Invalid email format
    Given the guest is not logged in
    When the guest submits the registration form with email "invalid-email", password "SecurePass123", and confirmation "SecurePass123"
    Then the system should display the message "Invalid email format."

  Scenario: Password does not meet complexity requirements
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@example.com", password "short", and confirmation "short"
    Then the system should display the message "Password must be at least 8 characters long."