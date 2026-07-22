Feature: User Profile Update

  Scenario: Update profile with valid information
    Given the customer is logged in
    When the customer updates the "user" with ID "guest@gmail.com"
    Then the "user" with ID "guest@gmail.com" should have "name" of "Updated Name"
    Then the system should display the message "Profile updated successfully."
  
  Scenario: Attempt to update profile with empty required fields
    Given the customer is logged in
    When the customer submits an empty required field
    Then an error message is displayed indicating the required field.

  Scenario: Attempt to update profile with unverified email format
    Given the customer is logged in
    When the customer tries to update with an unverified email format
    Then an error message appears.