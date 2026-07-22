Feature: User Account Deletion

  Scenario: Happy Path - Successful account deletion
    Given the customer is logged in
    When the customer initiates the deletion process and confirms
    Then the customer should be redirected to the "home" page
    Then the system should display the message "Your account has been deleted successfully."

  Scenario: Negative Path - Attempt to delete a non-existent account
    Given the customer is logged in
    Given a "customer" with ID "non-existent" does not exist
    When the customer initiates the deletion process and confirms
    Then the system should display the message "Account not found."

  Scenario: Boundary Case - Cancel account deletion
    Given the customer is logged in
    When the customer initiates the deletion process and cancels
    Then the customer should be redirected to the "profile" page