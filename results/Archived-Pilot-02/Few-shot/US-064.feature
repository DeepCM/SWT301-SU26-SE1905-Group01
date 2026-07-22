Feature: User Registration

  Scenario: Successful registration
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "Password123", and confirmation "Password123"
    Then the guest should be redirected to the "success" page
    Then the system should display the message "Registration successful."

  Scenario: Registration with already registered email
    Given the guest is not logged in
    Given a "user" with ID "test@example.com" exists
    When the guest submits the registration form with email "test@example.com", password "Password123", and confirmation "Password123"
    Then the guest should be redirected to the "registration" page
    Then the system should display the message "Email already registered."

  Scenario: Passwords do not match
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "Password123", and confirmation "Password456"
    Then the guest should be redirected to the "registration" page
    Then the system should display the message "Password not matching!"

  Scenario: Required fields are empty
    Given the guest is not logged in
    When the guest submits the registration form with email "", password "", and confirmation ""
    Then the guest should be redirected to the "registration" page
    Then the system should display the message "Email is required."
    Then the system should display the message "Password is required."
    Then the system should display the message "Confirmation is required."