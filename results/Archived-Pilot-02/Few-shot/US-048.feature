Feature: User Authentication Session Management

  Scenario: Maintain active session
    Given the customer is logged in
    When the customer remains active
    Then the customer should be redirected to the "home" page

  Scenario: Session expires due to inactivity
    Given the customer is logged in
    When the customer is inactive for a long time
    Then the customer should be redirected to the "login" page
    Then the system should display the message "Your session has expired. Please log in again."
    Then the HTTP response code should be 401

  Scenario: User logs out manually
    Given the customer is logged in
    When the customer logs out
    Then the customer should be redirected to the "login" page
    Then the system should display the message "You have been logged out successfully."
    Then the HTTP response code should be 200