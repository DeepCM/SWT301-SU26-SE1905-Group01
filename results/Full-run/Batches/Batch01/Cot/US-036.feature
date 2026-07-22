# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Columns: email, password
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the LoginSrv.java servlet:
#      - Branch Condition: if (userName == null || password == null) -> Routes to: login.jsp
#      - Branch Condition: else if (userName does not exist) -> Routes to: login.jsp with error message
#      - Branch Condition: else if (password is incorrect) -> Routes to: login.jsp with error message
# 
# Derived scenarios:
# - Happy Path: Valid login with existing credentials
# - Negative Path: Incorrect password
# - Boundary Case: Empty password

Feature: User Authentication Login

  Scenario: Successful login with valid credentials
    Given the customer is not logged in
    When the customer logs in with username "guest@gmail.com" and password "guest"
    Then the customer should be redirected to the "userHome" page

  Scenario: Unsuccessful login with incorrect password
    Given the customer is not logged in
    When the customer logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid credentials"
    And the customer should be redirected to the "login" page

  Scenario: Unsuccessful login with empty password
    Given the customer is not logged in
    When the customer logs in with username "guest@gmail.com" and password ""
    Then the system should display the message "Password cannot be blank"
    And the customer should be redirected to the "login" page