Feature: User Authentication - Edit Personal Details

  Scenario: Happy Path - Update Profile Information
    Given the customer is logged in
    When the customer sets the "email" of "profile" with ID "123" to "valid.email@example.com"
    When the customer sets the "name" of "profile" with ID "123" to "John Doe"
    When the customer sets the "phone" of "profile" with ID "123" to "1234567890"
    Then the profile with ID "123" should have "email" of "valid.email@example.com"
    Then the profile with ID "123" should have "name" of "John Doe"
    Then the profile with ID "123" should have "phone" of "1234567890"
    Then the customer should be redirected to the "profile" page
    Then the system should display the message "Profile information updated successfully"

  Scenario: Negative Path - Invalid Email Format
    Given the customer is logged in
    When the customer sets the "email" of "profile" with ID "123" to "invalid-email-format"
    Then the system should display the message "Invalid email format"
    Then the HTTP response code should be 400

  Scenario: Boundary Case - Required Fields Left Blank
    Given the customer is logged in
    When the customer sets the "email" of "profile" with ID "123" to ""
    When the customer sets the "name" of "profile" with ID "123" to ""
    Then the system should display the message "Required fields cannot be left blank"
    Then the HTTP response code should be 400