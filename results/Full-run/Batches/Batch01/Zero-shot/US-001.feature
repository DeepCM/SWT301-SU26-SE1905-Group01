Feature: User Authentication

  Scenario: User logs in with valid credentials
    Given the customer is logged in
    When the customer logs in with username "guest@gmail.com" and password "guest"
    Then the customer should be redirected to the "userHome" page

  Scenario: User enters incorrect password
    Given the customer is logged in
    When the customer logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid credentials"

  Scenario: User leaves fields empty
    Given the customer is not logged in
    When the customer logs in with username "" and password ""
    Then the system should display the message "Please fill in the required fields"