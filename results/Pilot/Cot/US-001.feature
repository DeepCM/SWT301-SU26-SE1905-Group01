# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Column: email
#      - Column: password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the LoginSrv.java servlet:
#      - Branch Condition: if (userName == null || password == null) -> Redirect to login.jsp
#      - Branch Condition: else if (userName is not registered) -> Redirect to login.jsp with error message
#      - Branch Condition: else if (password is incorrect) -> Redirect to login.jsp with error message
# 
# Derived scenarios:
# - Happy Path: Valid credentials leading to user dashboard.
# - Negative Path: Incorrect password leading to error message.
# - Boundary Case: Empty fields leading to error message.

Feature: User Login

  Scenario: Successful login with valid credentials
    Given the user with email "guest@gmail.com" exists
    And the user enters valid credentials
    When the user logs in with username "guest@gmail.com" and password "guest"
    Then the user should be redirected to the "userHome" page

  Scenario: Unsuccessful login with incorrect password
    Given the user with email "guest@gmail.com" exists
    And the user enters incorrect password
    When the user logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid credentials"

  Scenario: Unsuccessful login with unregistered email
    Given the user with email "unregistered@gmail.com" does not exist
    When the user logs in with username "unregistered@gmail.com" and password "somepassword"
    Then the system should display the message "Email not registered"

  Scenario: Unsuccessful login with empty fields
    Given the user leaves both fields empty
    When the user attempts to submit the login form
    Then the system should display the message "Please fill in the required fields"