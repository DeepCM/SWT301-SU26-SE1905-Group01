Feature: User Authentication - Strong Password Policies

  Scenario: Happy Path - Strong Password Accepted
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "StrongPass123!", and confirmation "StrongPass123!"
    Then the guest should be redirected to the "welcome" page
    Then the system should display the message "Registration successful"

  Scenario: Negative Path - Weak Password Guidance
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "weak", and confirmation "weak"
    Then the system should display the message "Please create a stronger password"

  Scenario: Boundary Case - Minimum Length Password Accepted
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "Min1!", and confirmation "Min1!"
    Then the guest should be redirected to the "welcome" page
    Then the system should display the message "Registration successful"