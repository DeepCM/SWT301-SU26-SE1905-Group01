Feature: User Profile Management

  Scenario: Admin updates a user's profile successfully
    Given the admin is logged in
    Given a "user" with ID "guest@gmail.com" exists
    When the admin accesses the user's profile
    When the admin updates the "name" of "user" with ID "guest@gmail.com" to "Updated User"
    Then the "user" with ID "guest@gmail.com" should have "name" of "Updated User"
    Then the admin should be redirected to the "userProfile" page
    Then the system should display the message "User profile updated successfully"

  Scenario: Admin tries to access a profile that does not exist
    Given the admin is logged in
    Given a "user" with ID "nonexistent@gmail.com" does not exist
    When the admin accesses the user's profile
    Then the system should display the message "User cannot be found"
    Then the admin should be redirected to the "adminViewProduct" page

  Scenario: Admin attempts to modify accounts without permission
    Given the admin is logged in
    Given the admin does not have permission to modify accounts
    When the admin accesses a user's profile
    Then the system should display the message "Access denied"
    Then the admin should be redirected to the "adminHome" page