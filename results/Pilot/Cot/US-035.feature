# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Column: email
#      - Column: password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For registration (RegisterSrv.java):
#      - Branch Condition: if (email already exists)
#      - Branch Condition: if (any fields are empty)
#      - Success path: Redirect to userHome.jsp
#      - Error path: Redirect back to register.jsp with error messages

Feature: User Registration

  Scenario: Successful registration with valid details
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@example.com", password "password123", and confirmation "password123"
    Then the guest should be redirected to the "userHome" page
    Then the system should display the message "Registration complete."

  Scenario: Registration fails due to already registered email
    Given the user with email "admin@gmail.com" exists
    Given the guest is not logged in
    When the guest submits the registration form with email "admin@gmail.com", password "password123", and confirmation "password123"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Email is already registered."

  Scenario: Registration fails due to empty fields
    Given the guest is not logged in
    When the guest submits the registration form with email "", password "password123", and confirmation "password123"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Email cannot be empty."
    
    When the guest submits the registration form with email "newuser@example.com", password "", and confirmation "password123"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Password cannot be empty."
    
    When the guest submits the registration form with email "newuser@example.com", password "password123", and confirmation ""
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Confirmation cannot be empty."