Feature: User Registration

  Scenario: User successfully registers and receives a confirmation email
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "StrongPassword123", and confirmation "StrongPassword123"
    Then the guest should be redirected to the "userHome" page
    Then the system should display the message "Registration successful. A confirmation email has been sent."

  Scenario: User receives an error message when trying to register with an existing email
    Given the guest is not logged in
    And a "user" with ID "existinguser@gmail.com" exists
    When the guest submits the registration form with email "existinguser@gmail.com", password "AnotherPassword123", and confirmation "AnotherPassword123"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Email is already registered."

  Scenario: User submits the registration form with an empty email field
    Given the guest is not logged in
    When the guest submits the registration form with email "", password "Password123", and confirmation "Password123"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Email field cannot be empty."