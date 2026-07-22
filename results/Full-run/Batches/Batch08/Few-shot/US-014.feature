Feature: Transaction Management

  Scenario: Admin views payment transaction history
    Given the admin is logged in
    When the admin views the transaction history
    Then all transactions should be displayed clearly

  Scenario: No payment transactions available
    Given the admin is logged in
    Given there are no transactions in the database
    When the admin checks the history
    Then the system should display the message "No transactions available"

  Scenario: Transaction retrieval fails
    Given the admin is logged in
    When a retrieval error occurs
    Then the system should display the message "Error retrieving transactions, please reload or check the database"