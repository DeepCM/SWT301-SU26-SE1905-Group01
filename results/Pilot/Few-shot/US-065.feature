Feature: User Authentication

  Scenario: Successful login with valid credentials
    Given the customer is registered with email "guest@gmail.com" and password "guest"
    When the customer logs in with username "guest@gmail.com" and password "guest"
    Then the customer should be redirected to the "userProfile" page

  Scenario: Unsuccessful login with incorrect credentials
    Given the customer is registered with email "guest@gmail.com" and password "guest"
    When the customer logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid username or password"

  Scenario: Unsuccessful login with unregistered email
    Given the customer is not registered with email "unregistered@gmail.com"
    When the customer logs in with username "unregistered@gmail.com" and password "guest"
    Then the system should display the message "Invalid username or password"

  Scenario: Unsuccessful login with empty password
    Given the customer is registered with email "guest@gmail.com" and password "guest"
    When the customer logs in with username "guest@gmail.com" and password ""
    Then the system should display the message "Password cannot be empty"