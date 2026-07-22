Feature: Edit Personal Details

  Scenario: Happy Path
    Given the customer is logged in
    When the customer sets the "email" of "profile" with ID "123" to "valid.email@example.com"
    When the customer sets the "name" of "profile" with ID "123" to "John Doe"
    When the customer sets the "phone" of "profile" with ID "123" to "1234567890"
    When the customer submits the registration form with email "valid.email@example.com", password "password123", and confirmation "password123"
    Then the customer should be redirected to the "profile" page
    Then the system should display the message "Profile information updated successfully."

  Scenario: Negative Path - Invalid Email Format
    Given the customer is logged in
    When the customer sets the "email" of "profile" with ID "123" to "invalid-email-format"
    When the customer submits the registration form with email "invalid-email-format", password "password123", and confirmation "password123"
    Then the system should display the message "Invalid email format."

  Scenario: Boundary Case - Required Fields Left Blank
    Given the customer is logged in
    When the customer sets the "email" of "profile" with ID "123" to ""
    When the customer submits the registration form with email "", password "password123", and confirmation "password123"
    Then the system should display the message "Required fields cannot be left blank."