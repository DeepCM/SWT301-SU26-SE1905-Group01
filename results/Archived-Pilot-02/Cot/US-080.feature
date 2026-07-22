Feature: User Registration

  Scenario: Successful registration of a guest user
    Given the guest is not logged in
    When the guest submits the registration form with email "unique@example.com", password "Password123", and confirmation "Password123"
    Then the guest should be redirected to the "account" page
    Then the system should display the message "Your account has been created successfully."

  Scenario: Registration with an existing email
    Given a "guest" with ID "existing@example.com" exists
    Given the guest is not logged in
    When the guest submits the registration form with email "existing@example.com", password "Password123", and confirmation "Password123"
    Then the guest should be redirected to the "registration" page
    Then the system should display the message "Email already in use."

  Scenario: Registration with a malformed email address
    Given the guest is not logged in
    When the guest submits the registration form with email "invalid-email", password "Password123", and confirmation "Password123"
    Then the guest should be redirected to the "registration" page
    Then the system should display the message "Please enter a valid email address."

  Scenario: Registration with names that exceed the character limit
    Given the guest is not logged in
    When the guest submits the registration form with email "unique@example.com", password "Password123", and confirmation "Password123"
    Then the guest should be redirected to the "registration" page
    Then the system should display the message "Name exceeds character limit."