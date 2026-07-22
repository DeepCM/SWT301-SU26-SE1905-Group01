Feature: User Authentication

  Scenario: Successful login
    Given the guest is not logged in
    When the guest logs in with username "validUser" and password "validPassword"
    Then the guest should be redirected to the "dashboard" page

  Scenario: Incorrect password
    Given the guest is not logged in
    When the guest logs in with username "validUser" and password "invalidPassword"
    Then the system should display the message "Login attempt failed. Please check your credentials."

  Scenario: Suspended account
    Given the guest is not logged in
    When the guest logs in with username "suspendedUser" and password "anyPassword"
    Then the system should display the message "Your account is suspended."