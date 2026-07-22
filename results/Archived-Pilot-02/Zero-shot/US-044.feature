Feature: User Profile Management

  Scenario: Happy Path - Update Profile Information
    Given the customer is logged in
    When the customer updates the "Profile" with ID "123" with name "John Doe", email "john.doe@example.com", and phone "1234567890"
    Then the "Profile" with ID "123" should have "name" of "John Doe"
    Then the "Profile" with ID "123" should have "email" of "john.doe@example.com"
    Then the system should display the message "Profile updated successfully"

  Scenario: Negative Path - Update Email to Existing Address
    Given the customer is logged in
    Given a "Profile" with ID "456" exists
    When the customer updates the "Profile" with ID "123" with email "existing.email@example.com"
    Then the system should display the message "The email is already in use"

  Scenario: Boundary Case - Required Fields Empty
    Given the customer is logged in
    When the customer updates the "Profile" with ID "123" with name "", email "", and phone ""
    Then the system should display the message "Fields cannot be blank"