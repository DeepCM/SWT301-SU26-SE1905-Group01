Feature: User Authentication

  Scenario: Successful login
    Given the customer is on the login page
    When the customer logs in with username "guest@gmail.com" and password "guest"
    Then the customer should be redirected to the "userHome" page

  Scenario: Login with unregistered email
    Given the customer is on the login page
    When the customer logs in with username "unknown@gmail.com" and password "password"
    Then the system should display the message "Email not found"

  Scenario: Login with empty password
    Given the customer is on the login page
    When the customer logs in with username "guest@gmail.com" and password ""
    Then the system should display the message "Password is required"