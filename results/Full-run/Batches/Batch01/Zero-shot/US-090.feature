Feature: Guest User Login Attempt Failure Notification

  Scenario: Successful login with valid credentials
    Given the guest is not logged in
    When the guest logs in with username "guest@gmail.com" and password "guest"
    Then the guest should be redirected to the "userHome" page

  Scenario: Failed login with incorrect password
    Given the guest is not logged in
    When the guest logs in with username "guest@gmail.com" and password "wrongpassword"
    Then the system should display the message "Login attempt failed. Please check your credentials."

  Scenario: Failed login due to suspended account
    Given the guest is not logged in
    When the guest logs in with username "suspended_user@gmail.com" and password "password"
    Then the system should display the message "Your account is suspended. Please contact support."