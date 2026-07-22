Feature: User Profile Management

  Scenario: Happy Path - Update Profile Information
    Given the customer is logged in
    When the customer updates the "profile" with ID "123" to "John Doe" and email "john.doe@example.com"
    Then the "profile" with ID "123" should have "name" of "John Doe"
    Then the "profile" with ID "123" should have "email" of "john.doe@example.com"
    Then the customer should be redirected to the "profile" page
    Then the system should display the message "Profile updated successfully"

  Scenario: Negative Path - Update Email to Existing Address
    Given the customer is logged in
    Given a "profile" with ID "456" exists
    Given the "profile" with ID "456" has "email" of "existing.email@example.com"
    When the customer updates the "profile" with ID "123" to "Jane Doe" and email "existing.email@example.com"
    Then the system should display the message "Email is already in use"
  
  Scenario: Boundary Case - Update with Empty Fields
    Given the customer is logged in
    When the customer updates the "profile" with ID "123" to "" and email ""
    Then the system should display the message "Fields cannot be blank"