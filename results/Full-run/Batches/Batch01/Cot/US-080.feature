# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Column: email
#      - Column: name
#      - Column: password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For registration (RegisterSrv.java):
#      - Branch Condition: if (userName == null || password == null)
#      - Branch Condition: if (email already exists)
#      - Branch Condition: if (email is malformed)

Feature: User Registration

  Scenario: Successful registration of a guest user
    Given the guest is not logged in
    And a "guest@gmail.com" with ID "guest@gmail.com" does not exist
    When the guest submits the registration form with email "guest@gmail.com", password "guest123", and confirmation "guest123"
    Then the "user" with ID "guest@gmail.com" should exist
    And the guest should be redirected to the "login" page
    And the system should display the message "Registration successful."

  Scenario: Registration with an existing email
    Given the guest is not logged in
    And a "guest@gmail.com" with ID "guest@gmail.com" exists
    When the guest submits the registration form with email "guest@gmail.com", password "guest123", and confirmation "guest123"
    Then the system should display the message "Email already exists."

  Scenario: Registration with a malformed email address
    Given the guest is not logged in
    And a "guest@gmail.com" with ID "guest@gmail.com" does not exist
    When the guest submits the registration form with email "invalid-email", password "guest123", and confirmation "guest123"
    Then the system should display the message "Invalid email address."

  Scenario: Registration with a name exceeding character limit
    Given the guest is not logged in
    And a "guest@gmail.com" with ID "guest@gmail.com" does not exist
    When the guest submits the registration form with email "newuser@gmail.com", password "guest123", and confirmation "guest123"
    And the name "ThisNameIsWayTooLongToBeValidAndShouldTriggerAnError"
    Then the system should display the message "Name exceeds character limit."