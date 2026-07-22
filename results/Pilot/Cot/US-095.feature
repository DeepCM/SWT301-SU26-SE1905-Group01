# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Columns: email, mobile
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For updating user profile information, the user must be logged in.
#    - If the user submits blank required fields, an error message should be displayed.
#    - If the user submits an invalid phone number format, an error message indicating format issues should be displayed.

Feature: User Profile Update

  Scenario: Update profile with valid details
    Given the customer is logged in
    When the customer submits valid updates with email "guest@gmail.com" and mobile "9876543210"
    Then their profile should be updated correctly
    And the system should display the message "Profile updated successfully."

  Scenario: Update profile with blank fields
    Given the customer is logged in
    When the customer submits blank required fields
    Then an appropriate error message is displayed
    And the system should display the message "Please fill in all required fields."

  Scenario: Update profile with invalid phone number format
    Given the customer is logged in
    When the customer enters an invalid phone number format "12345"
    Then an error message indicating format issues is displayed
    And the system should display the message "Invalid phone number format."