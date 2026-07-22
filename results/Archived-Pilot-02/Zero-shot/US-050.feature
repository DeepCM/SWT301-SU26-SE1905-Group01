Feature: User Authentication - Strong Password Policies

  Scenario: Accepting a strong password
    Given the customer is not logged in
    When the customer submits the registration form with email "test@example.com", password "StrongPass123!", and confirmation "StrongPass123!"
    Then the customer should be redirected to the "welcome" page
    Then the system should display the message "Registration successful"

  Scenario: Rejecting a weak password
    Given the customer is not logged in
    When the customer submits the registration form with email "test@example.com", password "weak", and confirmation "weak"
    Then the system should display the message "Please enter a stronger password"

  Scenario: Accepting a password at minimum length
    Given the customer is not logged in
    When the customer submits the registration form with email "test@example.com", password "MinLen1!", and confirmation "MinLen1!"
    Then the customer should be redirected to the "welcome" page
    Then the system should display the message "Registration successful"