Feature: User Registration

  Scenario: Successful registration of a guest user
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "password123", and confirmation "password123"
    Then the guest should be redirected to the "userHome" page
    Then the system should display the message "Account created successfully."

  Scenario: Registration with an existing email
    Given a "user" with ID "guest@gmail.com" exists
    Given the guest is not logged in
    When the guest submits the registration form with email "guest@gmail.com", password "password123", and confirmation "password123"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Email already exists."

  Scenario: Registration with a malformed email address
    Given the guest is not logged in
    When the guest submits the registration form with email "invalid-email", password "password123", and confirmation "password123"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Invalid email address."

  Scenario: Registration with a name exceeding character limit
    Given the guest is not logged in
    When the guest submits the registration form with email "uniqueuser@gmail.com", password "password123", and confirmation "password123"
    And the name is "ThisNameIsWayTooLongToBeAcceptedByTheSystem"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Name exceeds character limit."