Feature: Strong Password Policies

  Scenario: Accepting a strong password during registration
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "StrongPass123!", and confirmation "StrongPass123!"
    Then the guest should be redirected to the "userHome" page

  Scenario: Guiding the user to create a stronger password
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "weak", and confirmation "weak"
    Then the system should display the message "Please create a stronger password."

  Scenario: Accepting a password that meets the minimum length requirement
    Given the guest is not logged in
    When the guest submits the registration form with email "test@example.com", password "MinLen1!", and confirmation "MinLen1!"
    Then the guest should be redirected to the "userHome" page