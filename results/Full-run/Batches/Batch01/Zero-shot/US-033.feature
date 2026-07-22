Feature: Account Deletion

  Scenario: Happy Path - Successful account deletion
    Given the customer is logged in
    When the customer initiates the deletion process and confirms
    Then the customer should be redirected to the "index" page
    And the system should display the message "Your account has been deleted successfully."

  Scenario: Negative Path - Attempt to delete a non-existent account
    Given the customer is logged in
    When the customer tries to delete an account that does not exist
    Then the system should display the message "Account not found."

  Scenario: Boundary Case - Cancel account deletion
    Given the customer is logged in
    When the customer presses cancel during the account deletion confirmation
    Then the customer should be redirected to the "userProfile" page