Feature: User Authentication Session Management

  Scenario: Happy Path - Session remains active
    Given the customer is logged in
    When the customer remains active
    Then the customer should be redirected to the "dashboard" page

  Scenario: Negative Path - Session expires due to inactivity
    Given the customer is logged in
    When the customer leaves the session idle too long
    Then the customer should be redirected to the "login" page
    Then the system should display the message "Your session has expired. Please log in again."
    Then the HTTP response code should be 401

  Scenario: Boundary Case - Manual logout
    Given the customer is logged in
    When the customer logs out
    Then the customer should be redirected to the "login" page
    Then the system should display the message "You have been logged out successfully."
    Then the HTTP response code should be 200