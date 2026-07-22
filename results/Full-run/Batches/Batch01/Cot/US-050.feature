# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Column: password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - In the registration process, if the password does not meet the strong password criteria, the user should receive guidance on creating a stronger password.
#    - If the password meets the criteria, it should be accepted and registered.

Feature: Strong Password Policy Enforcement

  Scenario: Accept a strong password
    Given the guest is in the registration process
    When the guest submits the registration form with email "guest@gmail.com", password "StrongPass123!", and confirmation "StrongPass123!"
    Then the guest should be redirected to the "userHome" page
    And the system should display the message "Registration successful."

  Scenario: Reject a weak password
    Given the guest is in the registration process
    When the guest submits the registration form with email "guest@gmail.com", password "weak", and confirmation "weak"
    Then the guest should be redirected to the "register" page
    And the system should display the message "Please create a stronger password."

  Scenario: Accept a password at minimum length
    Given the guest is in the registration process
    When the guest submits the registration form with email "guest@gmail.com", password "MinLength1!", and confirmation "MinLength1!"
    Then the guest should be redirected to the "userHome" page
    And the system should display the message "Registration successful."