Feature: User Profile Update

  Scenario: Successfully update profile information
    Given the customer is logged in
    When the customer updates their profile with name "John Doe", mobile "9876543210", address "123 Main St", and pincode 123456
    Then the customer should be redirected to the "userProfile" page
    Then the system should display the message "Profile updated successfully."

  Scenario: Attempt to update profile with empty required fields
    Given the customer is logged in
    When the customer updates their profile with name "", mobile "9876543210", address "123 Main St", and pincode 123456
    Then the system should display the message "Name is required."

  Scenario: Attempt to update profile with unverified email format
    Given the customer is logged in
    When the customer updates their profile with name "John Doe", mobile "9876543210", address "123 Main St", and pincode "invalid"
    Then the system should display the message "Invalid pincode format."