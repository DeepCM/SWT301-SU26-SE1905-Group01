Feature: User Registration

  Scenario: Successful registration with valid details
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "password123", and confirmation "password123"
    Then the system should display the message "Registration complete."
    Then the guest should be redirected to the "login" page

  Scenario: Registration with an already registered email
    Given the guest is not logged in
    And a "user" with ID "guest@gmail.com" exists
    When the guest submits the registration form with email "guest@gmail.com", password "password123", and confirmation "password123"
    Then the system should display the message "Email is already registered."
    Then the guest should be redirected to the "register" page

  Scenario: Registration with empty required fields
    Given the guest is not logged in
    When the guest submits the registration form with email "", password "password123", and confirmation "password123"
    Then the system should display the message "Email cannot be empty."
    Then the guest should be redirected to the "register" page

    When the guest submits the registration form with email "newuser@gmail.com", password "", and confirmation "password123"
    Then the system should display the message "Password cannot be empty."
    Then the guest should be redirected to the "register" page

    When the guest submits the registration form with email "newuser@gmail.com", password "password123", and confirmation ""
    Then the system should display the message "Confirmation cannot be empty."
    Then the guest should be redirected to the "register" page