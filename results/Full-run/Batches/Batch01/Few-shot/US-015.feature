Feature: User Profile Update

  Scenario: Update profile with valid information
    Given the customer is logged in
    When the customer updates their profile with name "John Doe", email "john.doe@example.com", mobile "9876543210", address "123 Main St", and pincode "123456"
    Then the customer should be redirected to the "userProfile" page
    Then the system should display the message "Profile updated successfully"
    Then the customer’s profile should have email "john.doe@example.com"

  Scenario: Update profile with invalid email format
    Given the customer is logged in
    When the customer updates their profile with name "John Doe", email "john.doe@.com", mobile "9876543210", address "123 Main St", and pincode "123456"
    Then the system should display the message "Invalid email format"

  Scenario: Update profile with required fields left blank
    Given the customer is logged in
    When the customer updates their profile with name "", email "john.doe@example.com", mobile "9876543210", address "", and pincode "123456"
    Then the system should display the message "Required fields cannot be left blank"