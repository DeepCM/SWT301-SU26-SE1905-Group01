Feature: User Authentication - Edit Personal Details

  Scenario: Happy Path
    Given the customer is logged in
    When the customer submits the registration form with email "valid@example.com", password "password123", and confirmation "password123"
    When the customer updates the "profile" with ID "customer123"
    Then the "profile" with ID "customer123" should exist
    Then the "profile" with ID "customer123" should have "email" of "valid@example.com"

  Scenario: Negative Path
    Given the customer is logged in
    When the customer submits the registration form with email "invalid-email", password "password123", and confirmation "password123"
    Then the system should display the message "Invalid email format"

  Scenario: Boundary Case
    Given the customer is logged in
    When the customer submits the registration form with email "", password "password123", and confirmation "password123"
    Then the system should display the message "Required fields left blank"