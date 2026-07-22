# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For registration (RegisterSrv.java):
#      - Branch Condition: if (email already exists)
#      - Branch Condition: if (any required fields are missing)

Feature: User Registration

  Scenario: Successful registration with valid credentials
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "password123", and confirmation "password123"
    Then the guest should be redirected to the "login" page
    Then the system should display the message "Registration successful. Please log in."

  Scenario: Registration fails due to already registered email
    Given the user with email "guest@gmail.com" exists
    When the guest submits the registration form with email "guest@gmail.com", password "password123", and confirmation "password123"
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Email already registered."

  Scenario: Registration fails due to missing password
    Given the guest is not logged in
    When the guest submits the registration form with email "newuser@gmail.com", password "", and confirmation ""
    Then the guest should be redirected to the "register" page
    Then the system should display the message "Password is required."