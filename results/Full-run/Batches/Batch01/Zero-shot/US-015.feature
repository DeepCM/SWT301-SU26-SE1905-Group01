Feature: Edit Personal Details

  Scenario: Update personal details with valid information
    Given the customer is logged in
    When the customer updates their profile with email "valid.email@example.com" and name "John Doe"
    Then the customer should be redirected to the "userProfile" page
    Then the system should display the message "Profile updated successfully"

  Scenario: Attempt to update personal details with invalid email format
    Given the customer is logged in
    When the customer updates their profile with email "invalid-email" and name "John Doe"
    Then the system should display the message "Invalid email format"

  Scenario: Attempt to update personal details with required fields left blank
    Given the customer is logged in
    When the customer updates their profile with email "" and name "John Doe"
    Then the system should display the message "Email is required"