# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - Admin must be logged in to access user profiles.
#    - If the user does not exist, an error message should be displayed.
#    - If the admin does not have permission to modify accounts, an access denied message should be shown.

Feature: User Profile Management by Admin

  Background: 
    Given the admin is logged in

  Scenario: Update user profile successfully
    Given a "user" with ID "guest@gmail.com" exists
    When the admin accesses the user's profile
    And the admin updates the user's name to "Updated User"
    Then the user profile should be updated successfully
    And the "user" with ID "guest@gmail.com" should have "name" of "Updated User"

  Scenario: User not found
    Given a "user" with ID "nonexistent@gmail.com" does not exist
    When the admin tries to access the user's profile
    Then the system should display the message "User cannot be found"

  Scenario: Insufficient permissions to edit
    Given the admin does not have permission to modify accounts
    When the admin tries to access a user's profile
    Then the system should display the message "Access denied"