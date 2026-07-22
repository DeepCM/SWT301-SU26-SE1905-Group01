Feature: User Registration

  Scenario: Successful registration of a guest user
    Given the guest is not logged in
    When the guest submits the registration form with email "uniqueemail@example.com", password "validPassword", and confirmation "validPassword"
    Then the guest should be redirected to the "login" page
    Then the system should display the message "Account created successfully."

  Scenario: Registration with an existing email
    Given a "user" with ID "existingemail@example.com" exists
    Given the guest is not logged in
    When the guest submits the registration form with email "existingemail@example.com", password "validPassword", and confirmation "validPassword"
    Then the system should display the message "Email already exists."

  Scenario: Registration with a malformed email address
    Given the guest is not logged in
    When the guest submits the registration form with email "invalidemail", password "validPassword", and confirmation "validPassword"
    Then the system should display the message "Invalid email address."

  Scenario: Registration with a name that exceeds the character limit
    Given the guest is not logged in
    When the guest submits the registration form with email "uniqueemail@example.com", password "validPassword", and confirmation "validPassword"
    And the guest's name is "ThisNameIsWayTooLongToBeValidAndShouldTriggerAnError"
    Then the system should display the message "Name exceeds character limit."