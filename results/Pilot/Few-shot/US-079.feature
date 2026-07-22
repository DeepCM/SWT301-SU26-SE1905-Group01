Feature: User Authentication Login

  Scenario: Successful login with valid credentials
    Given a registered user with ID "guest@gmail.com" exists
    When the guest logs in with username "guest@gmail.com" and password "guest"
    Then the guest should be redirected to the "userHome" page

  Scenario: Unsuccessful login with incorrect password
    Given a registered user with ID "guest@gmail.com" exists
    When the guest logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Invalid username or password"

  Scenario: Unsuccessful login with empty credentials
    Given the guest is not logged in
    When the guest logs in with username "" and password ""
    Then the system should display the message "Username and password cannot be empty"