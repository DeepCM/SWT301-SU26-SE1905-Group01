Feature: User Profile Update

  Scenario: Happy Path
    Given the customer is logged in
    When the customer submits the registration form with email "user@example.com", password "password123", and confirmation "password123"
    When the customer updates the "profile" with ID "123" to include valid updates
    Then the "profile" with ID "123" should exist
    Then the customer should be redirected to the "profile" page
    Then the system should display the message "Your profile has been updated successfully."

  Scenario: Negative Path
    Given the customer is logged in
    When the customer updates the "profile" with ID "123" to include blank required fields
    Then the customer should be redirected to the "profile" page
    Then the system should display the message "Please fill in all required fields."

  Scenario: Boundary Case
    Given the customer is logged in
    When the customer updates the "profile" with ID "123" to include an invalid phone number format
    Then the customer should be redirected to the "profile" page
    Then the system should display the message "Invalid phone number format."