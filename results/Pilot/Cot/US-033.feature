# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Column: email
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - User Authentication Module:
#      - If the user is logged in, they can initiate the account deletion process.
#      - If the account does not exist, an error message should be displayed.
#      - If the user cancels the deletion process, they should be redirected back to the userProfile.jsp.

Feature: Account Deletion

  Scenario: Successful account deletion
    Given the customer is logged in
    When the customer initiates the deletion process and confirms
    Then the customer should be redirected to the index page
    And the "customer" with ID "guest@gmail.com" should not exist

  Scenario: Attempt to delete a non-existent account
    Given the customer is logged in
    When the customer tries to delete an account that does not exist
    Then the system should display the message "Account not found"

  Scenario: Cancel account deletion process
    Given the customer is logged in
    When the customer presses cancel during the account deletion confirmation
    Then the customer should be redirected to the "userProfile" page