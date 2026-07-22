Feature: Transaction History

  Scenario: View transaction history successfully
    Given the customer is logged in
    When the customer accesses their transaction history
    Then the customer should be redirected to the "transactionHistory.jsp" page
    And the system should display the message "List of transactions"

  Scenario: No transactions found
    Given the customer is logged in
    And the customer has no transactions
    When the customer accesses their transaction history
    Then the customer should be redirected to the "transactionHistory.jsp" page
    And the system should display the message "No transaction history found"

  Scenario: Access transaction history without logging in
    Given the customer is not logged in
    When the customer accesses their transaction history
    Then the customer should be redirected to the "login.jsp" page
    And the system should display the message "Please log in to view your transaction history"