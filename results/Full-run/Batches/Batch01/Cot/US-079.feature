# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Columns: email, password
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the LoginSrv.java servlet:
#      - Branch Condition: if (userName == null || password == null) -> Redirects to login.jsp
#      - Branch Condition: else if (invalid credentials) -> Displays error message
# 
# Derived scenarios:
# - Happy Path: Valid credentials lead to redirection to userHome.jsp.
# - Negative Path: Invalid credentials lead to an error message.
# - Boundary Case: Empty fields lead to an appropriate error message.

Feature: User Authentication Login

  Scenario: Successful login with valid credentials
    Given a registered user with valid credentials
    When the user logs in with username "guest@gmail.com" and password "guest"
    Then the user should be redirected to the "userHome" page

  Scenario: Unsuccessful login with invalid credentials
    Given a registered user with invalid credentials
    When the user logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid username or password."

  Scenario: Unsuccessful login with empty fields
    Given a user enters their credentials but both fields are empty
    When the user presses login
    Then the system should display the message "Username and password cannot be empty."