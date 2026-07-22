# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Columns: email, password
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For LoginSrv.java:
#      - Branch Condition: if (userName == null || password == null) -> Routes to: login.jsp
#      - Branch Condition: else if (userName != null && password != null) -> Successful login redirects to userHome.jsp
#      - Branch Condition: if (password is incorrect) -> Displays login error message
# 
# Derived scenarios:
# - Happy Path: Valid credentials leading to profile access.
# - Negative Path: Incorrect password leading to an error message.
# - Boundary Case: Empty fields leading to a prompt for required fields.

Feature: User Authentication Login

  Scenario: Happy Path - Successful login with valid credentials
    Given the customer is not logged in
    Given a "user" with ID "guest@gmail.com" exists
    When the customer logs in with username "guest@gmail.com" and password "guest"
    Then the customer should be redirected to the "userHome" page

  Scenario: Negative Path - Attempt to log in with incorrect password
    Given the customer is not logged in
    Given a "user" with ID "guest@gmail.com" exists
    When the customer logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid username or password"

  Scenario: Boundary Case - Attempt to log in with empty fields
    Given the customer is not logged in
    When the customer logs in with username "" and password ""
    Then the system should display the message "Please fill in required fields"