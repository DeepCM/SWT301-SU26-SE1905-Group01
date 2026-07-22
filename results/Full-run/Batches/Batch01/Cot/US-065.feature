# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Columns: email, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the LoginSrv.java servlet:
#      - Branch Condition: if (userName == null || password == null) -> Redirect to login.jsp
#      - Branch Condition: else if (userType == null || !userType.equals("customer")) -> Redirect to login.jsp

Feature: User Authentication - Login

  Scenario: Successful login with valid credentials
    Given the customer is registered with email "guest@gmail.com" and password "guest"
    When the customer logs in with username "guest@gmail.com" and password "guest"
    Then the customer should be redirected to the "userProfile" page

  Scenario: Unsuccessful login with incorrect credentials
    Given the customer is registered with email "guest@gmail.com" and password "guest"
    When the customer logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid username or password."

  Scenario: Unsuccessful login with unregistered email
    Given the customer is not registered with email "unregistered@gmail.com"
    When the customer logs in with username "unregistered@gmail.com" and password "anyPassword"
    Then the system should display the message "Invalid username or password."

  Scenario: Unsuccessful login with empty password
    Given the customer is registered with email "guest@gmail.com" and password "guest"
    When the customer logs in with username "guest@gmail.com" and password ""
    Then the system should display the message "Password cannot be empty."