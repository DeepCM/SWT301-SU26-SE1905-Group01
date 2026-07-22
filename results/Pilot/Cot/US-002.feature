# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Columns: email, password
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the registration process, the user is routed to RegisterSrv.java.
#    - The routing conditions include checks for valid email format and password complexity.
#    - If the email format is invalid or the password does not meet complexity requirements, an error message should be displayed.
# 
# Derived scenarios:
# - Happy Path: Valid email and password lead to successful account creation.
# - Negative Path: Invalid email format leads to an error message.
# - Boundary Case: Password that is too short leads to an error message indicating minimum length requirement.

Feature: User Registration

  Scenario: Successful account creation
    Given the user is not logged in
    When the user submits the registration form with email "newuser@example.com", password "SecurePass123", and confirmation "SecurePass123"
    Then the user should be redirected to the "login" page
    And the system should display the message "Account created successfully."

  Scenario: Invalid email format
    Given the user is not logged in
    When the user submits the registration form with email "invalid-email", password "SecurePass123", and confirmation "SecurePass123"
    Then the system should display the message "Invalid email format."

  Scenario: Password does not meet complexity requirements
    Given the user is not logged in
    When the user submits the registration form with email "newuser@example.com", password "short", and confirmation "short"
    Then the system should display the message "Password must be at least 8 characters long."