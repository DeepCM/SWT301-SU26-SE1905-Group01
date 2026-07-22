Feature: User Registration

  Scenario: Successful registration
    Given the guest is on the registration page
    When the guest submits the registration form with email "newuser@gmail.com", password "ValidPass123", and confirmation "ValidPass123"
    Then the guest should be redirected to the "login" page
    Then the system should display the message "Registration successful"

  Scenario: Registration with an already registered email
    Given the guest is on the registration page
    And a "user" with ID "guest@gmail.com" exists
    When the guest submits the registration form with email "guest@gmail.com", password "ValidPass123", and confirmation "ValidPass123"
    Then the guest should be redirected to the "registration" page
    Then the system should display the message "Email already in use"

  Scenario: Registration with empty required fields
    Given the guest is on the registration page
    When the guest submits the registration form with email "", password "", and confirmation ""
    Then the guest should be redirected to the "registration" page
    Then the system should display the message "Please fill in all fields"