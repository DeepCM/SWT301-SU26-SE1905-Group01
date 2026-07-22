Feature: User Authentication Login Failure Notifications

  Scenario: Successful login with valid credentials
    Given the guest is not logged in
    When the guest logs in with username "guest@gmail.com" and password "guest"
    Then the guest should be redirected to the "userHome" page

  Scenario: Login attempt with incorrect password
    Given the guest is not logged in
    When the guest logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Login failed. Please check your username and password."

  Scenario: Login attempt with suspended account
    Given the guest is not logged in
    When the guest logs in with username "suspendedUser@gmail.com" and password "password"
    Then the system should display the message "Your account is suspended. Please contact support."