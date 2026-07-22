Feature: User Registration

  Scenario: User successfully registers and receives a confirmation email
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@example.com", password "StrongPassword123", and confirmation "StrongPassword123"
    Then the guest should be redirected to the "confirmation" page
    Then the system should display the message "Registration successful. Please check your email for confirmation."

  Scenario: User receives an error message when trying to register with an existing email
    Given the customer is not logged in
    Given a "user" with ID "existinguser@example.com" exists
    When the customer submits the registration form with email "existinguser@example.com", password "AnotherPassword123", and confirmation "AnotherPassword123"
    Then the system should display the message "Email is already registered."

  Scenario: User submits the registration form with an empty email field
    Given the guest is not logged in
    When the guest submits the registration form with email "", password "Password123", and confirmation "Password123"
    Then the system should display the message "Email field cannot be empty."