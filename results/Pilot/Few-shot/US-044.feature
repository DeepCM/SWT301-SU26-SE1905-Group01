Feature: User Profile Management

  Scenario: Update profile information successfully
    Given the customer is logged in
    When the customer updates their profile with name "John Doe", email "john.doe@example.com", mobile "9876543210", address "123 Main St", and pincode 123456
    Then the customer should be redirected to the "userProfile" page
    Then the system should display the message "Profile updated successfully"

  Scenario: Attempt to update profile with empty fields
    Given the customer is logged in
    When the customer updates their profile with name "", email "", mobile "", address "", and pincode ""
    Then the customer should be redirected to the "userProfile" page
    Then the system should display the message "Fields cannot be blank"

  Scenario: Attempt to update email to an already registered address
    Given the customer is logged in
    Given a "user" with ID "guest@gmail.com" exists
    When the customer updates their profile with name "John Doe", email "guest@gmail.com", mobile "9876543210", address "123 Main St", and pincode 123456
    Then the customer should be redirected to the "userProfile" page
    Then the system should display the message "Email is already in use"