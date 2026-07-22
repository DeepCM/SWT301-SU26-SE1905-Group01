# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the userProfile.jsp, there are no specific routing conditions mentioned, but it is implied that the user must be logged in to access this page.
#    - The update logic for the user profile is not explicitly defined in the provided architecture, but it can be inferred that the user must provide valid data to update their profile.
#    - Edge cases include checking for empty fields and checking if the email already exists in the user table.

Feature: User Profile Management

  Scenario: Successfully update profile information
    Given the customer is logged in
    When the customer updates their profile with name "John Doe", email "john.doe@example.com", mobile "1234567890", address "123 Main St", and pincode 123456
    Then the customer should be redirected to the "userProfile" page
    And the system should display the message "Profile updated successfully."

  Scenario: Attempt to update profile with empty fields
    Given the customer is logged in
    When the customer updates their profile with name "", email "john.doe@example.com", mobile "", address "123 Main St", and pincode 123456
    Then the customer should be redirected to the "userProfile" page
    And the system should display the message "Fields cannot be blank."

  Scenario: Attempt to update email to an already registered address
    Given the customer is logged in
    And a "user" with email "existing.user@example.com" exists
    When the customer updates their profile with name "John Doe", email "existing.user@example.com", mobile "1234567890", address "123 Main St", and pincode 123456
    Then the customer should be redirected to the "userProfile" page
    And the system should display the message "Email is already in use."