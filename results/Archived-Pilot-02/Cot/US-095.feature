Feature: User Profile Update

  Scenario: Happy Path
    Given the customer is logged in
    When the customer submits the registration form with email "user@example.com", password "password123", and confirmation "password123"
    When the customer sets the "phone number" of "user@example.com" with ID "12345" to 1234567890
    Then the "user" with ID "12345" should have "phone number" of 1234567890
    When the customer submits payment of 0.0 for "user" with ID "12345"
    Then the transaction for "user" with ID "12345" should be "success"
  
  Scenario: Negative Path
    Given the customer is logged in
    When the customer sets the "phone number" of "user@example.com" with ID "12345" to ""
    Then the system should display the message "Phone number is required"
  
  Scenario: Boundary Case
    Given the customer is logged in
    When the customer sets the "phone number" of "user@example.com" with ID "12345" to "invalid_phone"
    Then the system should display the message "Invalid phone number format"