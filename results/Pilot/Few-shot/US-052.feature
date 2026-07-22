Feature: User Authentication Login

  Scenario: Successful login with valid credentials
    Given the customer is not logged in
    And a user with ID "guest@gmail.com" exists
    When the customer logs in with username "guest@gmail.com" and password "guest"
    Then the customer should be redirected to the "userProfile" page

  Scenario: Unsuccessful login with incorrect password
    Given the customer is not logged in
    And a user with ID "guest@gmail.com" exists
    When the customer logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid username or password"

  Scenario: Unsuccessful login with empty login fields
    Given the customer is not logged in
    When the customer logs in with username "" and password ""
    Then the system should display the message "Please fill in required fields"