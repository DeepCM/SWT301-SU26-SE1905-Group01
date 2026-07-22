Feature: User Session Management

  Scenario: User session remains active during activity
    Given the customer is logged in
    When the customer performs actions on the site
    Then the customer should be redirected to the userHome page
    And the system should display the message "Welcome back!"

  Scenario: User session expires due to inactivity
    Given the customer is logged in
    When the customer remains idle for a prolonged period
    Then the customer should be redirected to the index page
    And the system should display the message "Your session has expired. Please log in again."

  Scenario: User logs out manually
    Given the customer is logged in
    When the customer logs out
    Then the customer should be redirected to the index page
    And the system should display the message "You have been logged out successfully."