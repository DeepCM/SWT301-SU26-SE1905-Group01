# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the userProfile.jsp, there are no specific routing conditions mentioned, but it is implied that the user must be logged in to access this page.
#    - The update action will likely involve validation checks for required fields and format checks for the email.

Feature: Update User Profile Information
  As a Registered User
  I want to update my profile information to keep it current

  Background:
    Given the customer is logged in

  Scenario: Successfully update profile information
    Given the user enters valid profile information
    When the user submits the changes
    Then their profile is updated successfully

  Scenario: Attempt to update with empty required fields
    Given the user submits an empty required field
    When processed
    Then an error message is displayed indicating the required field

  Scenario: Attempt to update with an unverified email format
    Given the user tries to update with an unverified email format
    When submitted
    Then an error message appears