Feature: User Profile Management

  Scenario: Admin updates a user's profile successfully
    Given the admin is logged in
    Given a "user" with ID "user@example.com" exists
    When the admin accesses a user's profile
    When the admin makes changes
    Then the user profile should be updated successfully
    Then the admin should be redirected to the "userProfile" page

  Scenario: Admin tries to access a profile that does not exist
    Given the admin is logged in
    Given a "user" with ID "nonexistent@example.com" does not exist
    When the admin accesses a user's profile
    Then the system should display the message "User cannot be found"
    Then the admin should be redirected to the "userProfile" page

  Scenario: Admin does not have permission to modify accounts
    Given the admin is logged in
    When the admin tries to access a user's profile
    Then the system should display the message "Access denied"
    Then the admin should be redirected to the "userProfile" page