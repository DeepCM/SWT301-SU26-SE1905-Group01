Feature: User Account Deletion

  Scenario: Successful account deletion
    Given the customer is logged in
    When the customer initiates the deletion process and confirms
    Then the customer should be redirected to the index page
    And the "customer" with ID "guest@gmail.com" should not exist
    Then the system should display the message "Your account has been deleted successfully."

  Scenario: Attempt to delete a non-existent account
    Given the customer is logged in
    When the customer tries to delete an account with ID "nonexistent@gmail.com"
    Then the system should display the message "Account not found."

  Scenario: Cancel account deletion process
    Given the customer is logged in
    When the customer initiates the deletion process and cancels
    Then the customer should be redirected to the userProfile page
    And the "customer" with ID "guest@gmail.com" should exist
    Then the system should display the message "Account deletion cancelled."