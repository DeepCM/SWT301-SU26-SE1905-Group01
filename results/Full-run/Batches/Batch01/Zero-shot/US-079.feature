Feature: User Authentication

  Scenario: Happy Path - Successful login
    Given a registered user with valid credentials
    When the customer logs in with username "guest@gmail.com" and password "guest"
    Then the customer should be redirected to the "userHome" page

  Scenario: Negative Path - Incorrect password
    Given a registered user with invalid credentials
    When the customer logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid username or password."

  Scenario: Boundary Case - Empty fields
    Given a user enters their credentials but both fields are empty
    When the customer presses login
    Then the system should display the message "Please enter username and password."