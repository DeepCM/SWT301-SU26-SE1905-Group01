Feature: User Authentication

  Scenario: Happy Path - Successful login with valid credentials
    Given the user is not logged in
    When the user logs in with username "guest@gmail.com" and password "guest"
    Then the user should be redirected to the "userProfile" page

  Scenario: Negative Path - Attempt to log in with incorrect password
    Given the user is not logged in
    When the user logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid username or password."

  Scenario: Boundary Case - Attempt to log in with empty login fields
    Given the user is not logged in
    When the user logs in with username "" and password ""
    Then the system should display the message "Please fill in required fields."