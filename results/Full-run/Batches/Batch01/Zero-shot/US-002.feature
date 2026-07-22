Feature: User Registration

  Scenario: Successful account creation
    Given the guest is not logged in
    Given a "user" with ID "guest@gmail.com" does not exist
    When the guest submits the registration form with email "guest@gmail.com", password "ValidPass123", and confirmation "ValidPass123"
    Then the "user" with ID "guest@gmail.com" should exist
    Then the guest should be redirected to the "login" page

  Scenario: Invalid email format
    Given the guest is not logged in
    Given a "user" with ID "invalid-email" does not exist
    When the guest submits the registration form with email "invalid-email", password "ValidPass123", and confirmation "ValidPass123"
    Then the system should display the message "Invalid email format"

  Scenario: Password does not meet complexity requirements
    Given the guest is not logged in
    Given a "user" with ID "short" does not exist
    When the guest submits the registration form with email "short@gmail.com", password "123", and confirmation "123"
    Then the system should display the message "Password must be at least 8 characters long"