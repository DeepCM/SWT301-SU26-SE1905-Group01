Feature: User Registration

  Scenario: Successful registration
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@example.com", password "password123", and confirmation "password123"
    Then the system should display the message "Registration complete."
    Then the guest should be redirected to the "login" page

  Scenario: Registration with already registered email
    Given the guest is not logged in
    And a "user" with ID "guest@gmail.com" exists
    When the guest submits the registration form with email "guest@gmail.com", password "password123", and confirmation "password123"
    Then the system should display the message "Email is already registered."

  Scenario: Registration with empty fields
    Given the guest is not logged in
    When the guest submits the registration form with email "", password "", and confirmation ""
    Then the system should display the message "Field cannot be empty."