Feature: User Profile Management

  Scenario: User updates profile information successfully
    Given the customer is logged in
    When the customer updates their profile with name "John Doe", email "john.doe@example.com", mobile "1234567890", address "123 Main St", and pincode 123456
    Then the customer should be redirected to the "userProfile" page
    Then the system should display the message "Profile updated successfully"

  Scenario: User attempts to update email to an already registered address
    Given the customer is logged in
    And a "user" with ID "existing.user@example.com" exists
    When the customer updates their profile with name "John Doe", email "existing.user@example.com", mobile "1234567890", address "123 Main St", and pincode 123456
    Then the customer should be redirected to the "userProfile" page
    Then the system should display the message "The email is already in use"

  Scenario: User leaves required fields empty during profile update
    Given the customer is logged in
    When the customer updates their profile with name "", email "", mobile "", address "", and pincode 123456
    Then the customer should be redirected to the "userProfile" page
    Then the system should display the message "Fields cannot be blank"