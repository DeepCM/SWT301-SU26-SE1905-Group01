Feature: User Registration

  Scenario: Successful registration
    Given the guest is not logged in
    Given the guest provides valid registration data
    When the guest submits the registration form with email "newuser@gmail.com", password "password123", and confirmation "password123"
    Then the guest should be redirected to the "userHome" page
    Then the system should display the message "Registration successful!"

  Scenario: Registration with already registered email
    Given the guest is not logged in
    Given a "user" with ID "guest@gmail.com" exists
    When the guest submits the registration form with email "guest@gmail.com", password "password123", and confirmation "password123"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Email already registered!"

  Scenario: Registration with password not matching confirmation
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "password123", and confirmation "password456"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Password not matching!"

  Scenario: Registration with empty required fields
    Given the guest is not logged in
    When the guest submits the registration form with email "", password "", and confirmation ""
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Email is required!"
    Then the system should display the message "Password is required!"
    Then the system should display the message "Confirmation is required!"