# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Columns: email, name, mobile, address, pincode
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the userProfile.jsp, there are no specific routing conditions mentioned, but it is implied that the user must be logged in to access this page.
#    - Validation checks for email format and required fields are necessary before saving changes to the user profile.

Feature: Edit User Profile

  Scenario: Happy Path - Update Profile with Valid Information
    Given the customer is logged in
    And the customer has a profile with email "guest@gmail.com", name "Guest User", mobile "9876543234", address "K.P Road, Gaya, Bihar - India", and pincode "879767"
    When the customer updates their profile with name "Updated User", email "updated@gmail.com", mobile "9876543210", address "New Address", and pincode "123456"
    Then the customer should be redirected to the "userProfile" page
    And the "user" with email "updated@gmail.com" should have "name" of "Updated User"
    And the "user" with email "updated@gmail.com" should have "mobile" of "9876543210"
    And the "user" with email "updated@gmail.com" should have "address" of "New Address"
    And the "user" with email "updated@gmail.com" should have "pincode" of "123456"

  Scenario: Negative Path - Update Profile with Invalid Email Format
    Given the customer is logged in
    And the customer has a profile with email "guest@gmail.com", name "Guest User", mobile "9876543234", address "K.P Road, Gaya, Bihar - India", and pincode "879767"
    When the customer updates their profile with name "Updated User", email "invalid-email", mobile "9876543210", address "New Address", and pincode "123456"
    Then the system should display the message "Invalid email format"

  Scenario: Boundary Case - Update Profile with Required Fields Left Blank
    Given the customer is logged in
    And the customer has a profile with email "guest@gmail.com", name "Guest User", mobile "9876543234", address "K.P Road, Gaya, Bihar - India", and pincode "879767"
    When the customer updates their profile with name "", email "updated@gmail.com", mobile "", address "", and pincode ""
    Then the system should display the message "Required fields cannot be left blank"