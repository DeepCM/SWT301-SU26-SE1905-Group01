Feature: User Profile Update

  Scenario: Happy Path
    Given the customer is logged in
    When the customer submits the registration form with email "user@example.com", password "password123", and confirmation "password123"
    When the customer updates the "profile" with ID "user123"
    Then the "profile" with ID "user123" should exist
    Then the customer should be redirected to the "profile" page
    Then the system should display the message "Profile updated successfully"

  Scenario: Negative Path
    Given the customer is logged in
    When the customer updates the "profile" with ID "user123"
    Then the customer should be redirected to the "profile" page
    Then the system should display the message "Error: Required fields cannot be blank"

  Scenario: Boundary Case
    Given the customer is logged in
    When the customer updates the "profile" with ID "user123"
    Then the customer should be redirected to the "profile" page
    Then the system should display the message "Error: Invalid phone number format"