# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Column: email
#      - Column: password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the registration process, the RegisterSrv.java servlet handles the registration logic.
#    - Branch Condition: if (email already exists in user table)
#    - Branch Condition: if (password does not meet strength criteria)
#    - Successful registration redirects to userHome.jsp.
#    - If registration fails due to existing email, it should display an error message.
#    - If registration fails due to weak password, it should display an error message.
#    - If the email field is empty, it should display an error message.

Feature: User Registration

  Scenario: Successful registration
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "StrongPass123", and confirmation "StrongPass123"
    Then the guest should be redirected to the "userHome" page
    And the system should display the message "Registration successful. A confirmation email has been sent."

  Scenario: Registration with an existing email
    Given the guest is not logged in
    And a "user" with ID "newuser@gmail.com" exists
    When the guest submits the registration form with email "newuser@gmail.com", password "StrongPass123", and confirmation "StrongPass123"
    Then the guest should be redirected to the "register" page
    And the system should display the message "Email already registered."

  Scenario: Registration with a weak password
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "weak", and confirmation "weak"
    Then the guest should be redirected to the "register" page
    And the system should display the message "Password does not meet strength criteria."

  Scenario: Registration with an empty email field
    Given the guest is not logged in
    When the guest submits the registration form with email "", password "StrongPass123", and confirmation "StrongPass123"
    Then the guest should be redirected to the "register" page
    And the system should display the message "Email field cannot be empty."