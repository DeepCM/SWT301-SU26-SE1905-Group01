# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Column: email
#      - Column: password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the LoginSrv.java servlet:
#      - Branch Condition: if (userName == null || password == null) -> Redirect to login.jsp
#      - Branch Condition: else if (userName does not exist) -> Redirect to login.jsp with error message "Email not found"
#      - Branch Condition: else if (password is incorrect) -> Redirect to login.jsp with error message "Invalid password"
#    - The user must be redirected to userHome.jsp upon successful login.

Feature: User Authentication Login

  Scenario: Successful login with valid credentials
    Given I am on the login page
    When I log in with username "guest@gmail.com" and password "guest"
    Then I should be redirected to the "userHome" page

  Scenario: Unregistered email login attempt
    Given I am on the login page
    When I log in with username "unknown@gmail.com" and password "guest"
    Then the system should display the message "Email not found"
    And I should be redirected to the "login" page

  Scenario: Empty password field
    Given I am on the login page
    When I log in with username "guest@gmail.com" and password ""
    Then the system should display the message "Password is required"
    And I should be redirected to the "login" page