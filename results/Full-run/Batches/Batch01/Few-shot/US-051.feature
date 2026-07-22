Feature: User Registration

  Scenario: Successful registration with valid credentials
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "password123", and confirmation "password123"
    Then the system should display the message "Registration successful. Please check your email to confirm your account."
    Then the guest should be redirected to the "login" page

  Scenario: Registration with an already registered email
    Given the guest is not logged in
    And a "user" with ID "guest@gmail.com" exists
    When the guest submits the registration form with email "guest@gmail.com", password "password123", and confirmation "password123"
    Then the system should display the message "Email already registered."
    Then the guest should be redirected to the "register" page

  Scenario: Registration attempt with missing password
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "", and confirmation ""
    Then the system should display the message "Password is required."
    Then the guest should be redirected to the "register" page