Feature: User Authentication Login

  Scenario: Successful login with valid credentials
    Given the customer is registered
    When the customer logs in with username "guest@gmail.com" and password "guest"
    Then the customer should be redirected to the "userHome" page

  Scenario: Unsuccessful login with incorrect password
    Given the customer is registered
    When the customer logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid username or password"

  Scenario: Unsuccessful login with unregistered email
    Given the customer is not registered
    When the customer logs in with username "unregistered@gmail.com" and password "password"
    Then the system should display the message "Invalid username or password"

  Scenario: Unsuccessful login with empty fields
    Given the customer is registered
    When the customer logs in with username "" and password ""
    Then the system should display the message "Please fill in all required fields"