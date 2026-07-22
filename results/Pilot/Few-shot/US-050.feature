Feature: Strong Password Policy Enforcement

  Scenario: Accepting a strong password during registration
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "StrongPass123!", and confirmation "StrongPass123!"
    Then the guest should be redirected to the "userHome" page
    And the system should display the message "Registration successful"

  Scenario: Guiding user to create a stronger password
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "weak", and confirmation "weak"
    Then the guest should be redirected to the "register" page
    And the system should display the message "Please create a stronger password"

  Scenario: Accepting a password at the minimum length
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "Min123!", and confirmation "Min123!"
    Then the guest should be redirected to the "userHome" page
    And the system should display the message "Registration successful"