# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: transactions
#      - Columns: transid, username, time, amount
#    - Table: user
#      - Columns: email, name, mobile, address, pincode, password
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For accessing transaction history:
#      - If the user is not logged in, redirect to login.jsp.
#      - If the user has no transactions, display a message indicating no history.
#      - If the user has transactions, display the list of transactions.

Feature: Transaction History Management
  As a user
  I want to view my payment transaction history
  So that I can track my spending

  Background:
    Given the user is logged in

  Scenario: View transaction history with existing transactions
    Given a "transaction" with ID "TR10001" exists
    When the user accesses their transaction history
    Then the user should be redirected to the "transaction history" page
    And the user should see a list of their transactions

  Scenario: View transaction history with no transactions
    Given the user has no transactions
    When the user accesses their transaction history
    Then the user should be redirected to the "transaction history" page
    And the system should display the message "No transaction history found."

  Scenario: Access transaction history without being logged in
    Given the user is not logged in
    When the user accesses their transaction history
    Then the user should be redirected to the "login" page
    And the system should display the message "Please log in to view your transaction history."