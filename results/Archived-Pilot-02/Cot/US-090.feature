Feature: User Authentication

  Scenario: Guest user login attempt with incorrect password
    Given the guest is not logged in
    When the guest logs in with username "guestUser" and password "wrongPassword"
    Then the system should display the message "Login failed. Please check your credentials."

  Scenario: Guest user login attempt with suspended account
    Given the guest is not logged in
    When the guest logs in with username "suspendedUser" and password "anyPassword"
    Then the system should display the message "Your account is suspended."