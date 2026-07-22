Feature: User Profile Update

  Scenario: Happy path for updating profile information
    Given the customer is logged in
    When the customer updates their profile with name "John Doe", mobile "9876543210", address "123 Main St", and pincode 123456
    Then the customer should be redirected to the "userProfile" page
    Then the system should display the message "Profile updated successfully."
    Then the "user" with email "guest@gmail.com" should have "mobile" of 9876543210

  Scenario: Negative path for updating profile with blank fields
    Given the customer is logged in
    When the customer updates their profile with name "", mobile "", address "", and pincode ""
    Then the customer should be redirected to the "userProfile" page
    Then the system should display the message "All fields are required."

  Scenario: Boundary case for invalid phone number format
    Given the customer is logged in
    When the customer updates their profile with name "John Doe", mobile "invalid_phone", address "123 Main St", and pincode 123456
    Then the customer should be redirected to the "userProfile" page
    Then the system should display the message "Invalid phone number format."