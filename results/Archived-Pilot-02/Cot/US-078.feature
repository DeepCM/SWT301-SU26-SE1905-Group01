Feature: User Profile Update

  Scenario: Happy Path
    Given the customer is logged in
    When the customer updates the "Profile" with ID "123" 
    Then the "Profile" with ID "123" should exist
    Then the system should display the message "Profile updated successfully"

  Scenario: Negative Path
    Given the customer is logged in
    When the customer updates the "Profile" with ID "123" 
    Then the system should display the message "Required field cannot be empty"

  Scenario: Boundary Case
    Given the customer is logged in
    When the customer updates the "Profile" with ID "123" 
    Then the system should display the message "Invalid email format"