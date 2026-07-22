# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: transactions
#      - Columns: transid, username, time, amount
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - The admin must be logged in to view the transaction history.
#    - If there are no transactions available, an appropriate message should be displayed.
#    - If a retrieval error occurs, an error message should prompt the admin to reload or check the database.

Feature: Transaction History Viewing

  Scenario: Admin views transaction history successfully
    Given the admin is logged in
    When the admin views the transaction history
    Then all transactions should be displayed clearly

  Scenario: No payment transactions available
    Given the admin is logged in
    And there are no transactions in the database
    When the admin checks the history
    Then the system should display the message "No transactions available."

  Scenario: Transaction retrieval fails
    Given the admin is logged in
    When a retrieval error occurs
    Then the system should display the message "Error retrieving transactions. Please reload or check the database."