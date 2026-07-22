Feature: User Registration

  Scenario: Successful registration
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "StrongPass123", and confirmation "StrongPass123"
    Then the guest should be redirected to the "login" page
    Then the system should display the message "Registration successful. Please check your email for confirmation."

  Scenario: Registration with an existing email
    Given the guest is not logged in
    And a "user" with ID "guest@gmail.com" exists
    When the guest submits the registration form with email "guest@gmail.com", password "AnotherPass123", and confirmation "AnotherPass123"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Email already registered."

  Scenario: Registration with an empty email field
    Given the guest is not logged in
    When the guest submits the registration form with email "", password "StrongPass123", and confirmation "StrongPass123"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Email field cannot be empty."