Feature: Update Profile Information

  Scenario: Happy Path - User updates profile with valid details
    Given the customer is logged in
    When the customer submits the registration form with email "guest@gmail.com", password "guest", and confirmation "guest"
    When the customer updates the "mobile" of "guest@gmail.com" with ID "9876543234"
    Then the "user" with ID "guest@gmail.com" should have "mobile" of 9876543234

  Scenario: Negative Path - User submits blank required fields
    Given the customer is logged in
    When the customer updates the "mobile" of "guest@gmail.com" with ID ""
    Then the system should display the message "Mobile number cannot be blank"

  Scenario: Boundary Case - User enters an invalid phone number format
    Given the customer is logged in
    When the customer updates the "mobile" of "guest@gmail.com" with ID "12345abc"
    Then the system should display the message "Invalid phone number format"