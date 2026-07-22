Feature: User Registration

  Scenario: Successful registration
    Given the guest is not logged in
    Given the guest provides valid registration data
    When the guest submits the registration form with email "guest@gmail.com", password "guest", and confirmation "guest"
    Then the system should display the message "Registration successful."
    Then the guest should be redirected to the "userHome" page

  Scenario: Registration with already registered email
    Given the guest is not logged in
    Given the guest provides an already registered email
    When the guest submits the registration form with email "admin@gmail.com", password "guest", and confirmation "guest"
    Then the system should display the message "Email already registered."

  Scenario: Registration with empty fields
    Given the guest is not logged in
    Given the guest leaves some fields empty
    When the guest attempts to submit the registration form with email "", password "", and confirmation ""
    Then the system should display specific error messages for each empty field.