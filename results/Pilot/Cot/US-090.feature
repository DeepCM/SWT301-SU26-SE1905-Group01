# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Column: email
#      - Column: password
#    - Table: transactions
#      - Column: username
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For LoginSrv.java:
#      - Branch Condition: if (userName == null || password == null) -> Routes to: login.jsp
#      - Branch Condition: else if (userType == null) -> Routes to: login.jsp (for suspended accounts)
#      - Successful login routes to: userHome.jsp

Feature: User Authentication - Login Failure Notification

  Scenario: User provides an incorrect username
    Given the guest is not logged in
    When the guest logs in with username "invalid_user@gmail.com" and password "guest"
    Then the system should display the message "Invalid username or password."

  Scenario: User enters an incorrect password
    Given the guest is not logged in
    When the guest logs in with username "guest@gmail.com" and password "wrong_password"
    Then the system should display the message "Invalid username or password."

  Scenario: User attempts to access their account but their account is suspended
    Given the guest is not logged in
    When the guest logs in with username "suspended_user@gmail.com" and password "guest"
    Then the system should display the message "Your account is suspended."