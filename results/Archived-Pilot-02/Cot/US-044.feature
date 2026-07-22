Feature: User Profile Management

  Scenario: Happy Path - Update Profile Information
    Given the customer is logged in
    When the customer updates the "profile" with ID "123" to "John Doe", "john.doe@example.com", and "newpassword"
    Then the "profile" with ID "123" should have "name" of "John Doe"
    Then the "profile" with ID "123" should have "email" of "john.doe@example.com"
    Then the system should display the message "Profile updated successfully"

  Scenario: Negative Path - Update Email to Existing Address
    Given the customer is logged in
    Given a "profile" with ID "124" exists
    When the customer updates the "profile" with ID "123" to "John Doe", "existing.email@example.com", and "newpassword"
    Then the system should display the message "The email is already in use"

  Scenario: Boundary Case - Submit with Empty Fields
    Given the customer is logged in
    When the customer updates the "profile" with ID "123" to "", "", and ""
    Then the system should display the message "Fields cannot be blank"