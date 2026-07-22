Feature: User Session Management

  Scenario: Maintain active session during user activity
    Given the customer is logged in
    When the customer remains active on the site
    Then the customer should be redirected to the "userHome" page

  Scenario: Automatic logout due to inactivity
    Given the customer is logged in
    When the customer is inactive for a prolonged period
    Then the customer should be redirected to the "login" page
    And the system should display the message "Your session has expired due to inactivity."

  Scenario: Manual logout
    Given the customer is logged in
    When the customer logs out
    Then the customer should be redirected to the "index" page
    And the system should display the message "You have been logged out successfully."