Feature: User Authentication

  Scenario: Successful login with valid credentials
    Given the customer is not logged in
    When the customer logs in with username "guest@gmail.com" and password "guest"
    Then the customer should be redirected to the "userHome" page

  Scenario: Unsuccessful login with incorrect password
    Given the customer is not logged in
    When the customer logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid credentials"
    Then the customer should be redirected to the "login" page

  Scenario: Unsuccessful login with unregistered email
    Given the customer is not logged in
    When the customer logs in with username "unregistered@gmail.com" and password "guest"
    Then the system should display the message "Invalid credentials"
    Then the customer should be redirected to the "login" page

  Scenario: Unsuccessful login with empty password
    Given the customer is not logged in
    When the customer logs in with username "guest@gmail.com" and password ""
    Then the system should display the message "Password cannot be blank"
    Then the customer should be redirected to the "login" page