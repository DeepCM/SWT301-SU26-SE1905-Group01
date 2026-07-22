Feature: User Registration

  Scenario: Successful registration
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "password123", and confirmation "password123"
    Then the system should display the message "Registration successful. Please check your email to confirm your account."

  Scenario: Registration with already registered email
    Given the guest is not logged in
    And a "user" with ID "newuser@gmail.com" exists
    When the guest submits the registration form with email "newuser@gmail.com", password "password123", and confirmation "password123"
    Then the system should display the message "Email already registered."

  Scenario: Registration with missing password
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "", and confirmation ""
    Then the system should display the message "Password is required."