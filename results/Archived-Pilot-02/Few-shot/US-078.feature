Feature: User Profile Update

  Scenario: Happy Path - Update Profile Successfully
    Given the customer is logged in
    When the customer updates the "Profile" with ID "123" to valid information
    Then the "Profile" with ID "123" should have "status" of "updated"
    Then the customer should be redirected to the "Profile" page
    Then the system should display the message "Profile updated successfully"

  Scenario: Negative Path - Required Field Empty
    Given the customer is logged in
    When the customer updates the "Profile" with ID "123" to empty required fields
    Then the system should display the message "Required field cannot be empty"
    Then the HTTP response code should be 400

  Scenario: Boundary Case - Unverified Email Format
    Given the customer is logged in
    When the customer updates the "Profile" with ID "123" to an unverified email format
    Then the system should display the message "Invalid email format"
    Then the HTTP response code should be 400