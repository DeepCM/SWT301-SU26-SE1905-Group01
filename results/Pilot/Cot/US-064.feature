# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Column: email
#      - Column: password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For registration (RegisterSrv.java):
#      - Branch Condition: if (email already exists)
#      - Branch Condition: if (password is null || confirmation is null)
#      - Branch Condition: if (password != confirmation)
#      - Routes to: success message or error messages based on conditions

Feature: User Registration

  Scenario: Successful registration
    Given the guest is not logged in
    Given the user provides valid registration data with email "newuser@gmail.com", password "password123", and confirmation "password123"
    When the guest submits the registration form
    Then the system should display the message "Registration successful!"
    Then the guest should be redirected to the "login" page

  Scenario: Registration with already registered email
    Given the guest is not logged in
    Given the user provides registration data with email "guest@gmail.com", password "password123", and confirmation "password123"
    When the guest submits the registration form
    Then the system should display the message "Email already registered!"

  Scenario: Registration with empty fields
    Given the guest is not logged in
    Given the user provides registration data with email "", password "", and confirmation ""
    When the guest submits the registration form
    Then the system should display the message "Email is required!"
    Then the system should display the message "Password is required!"
    Then the system should display the message "Confirmation is required!"

  Scenario: Registration with password not matching confirmation
    Given the guest is not logged in
    Given the user provides registration data with email "newuser@gmail.com", password "password123", and confirmation "password456"
    When the guest submits the registration form
    Then the system should display the message "Password not matching!"