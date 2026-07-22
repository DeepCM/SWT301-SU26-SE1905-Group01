Feature: User Profile Management

  Scenario: Happy Path - Update User Profile
    Given the admin is logged in
    Given a "user" with ID "123" exists
    When the admin accesses a user's profile
    When the admin updates the "user" with ID "123"
    Then the "user" with ID "123" should exist
    Then the system should display the message "User profile updated successfully"

  Scenario: Negative Path - User Not Found
    Given the admin is logged in
    Given a "user" with ID "999" does not exist
    When the admin accesses a user's profile
    Then the system should display the message "User cannot be found"

  Scenario: Boundary Case - Insufficient Permissions
    Given the admin is logged in
    Given the admin does not have permission to modify accounts
    When the admin accesses a user's profile
    Then the system should display the message "Access denied"