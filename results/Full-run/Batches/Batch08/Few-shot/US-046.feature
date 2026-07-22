Feature: Transaction History Management

  Scenario: View transaction history successfully
    Given the customer is logged in
    And the customer has made at least one transaction
    When the customer accesses their transaction history
    Then the customer should be redirected to the "transactionHistory.jsp" page
    And the system should display a list of the customer's transactions

  Scenario: No transactions found
    Given the customer is logged in
    And the customer has not made any transactions
    When the customer accesses their transaction history
    Then the customer should be redirected to the "transactionHistory.jsp" page
    And the system should display the message "No transaction history found."

  Scenario: Access transaction history without being logged in
    Given the customer is not logged in
    When the customer accesses their transaction history
    Then the customer should be redirected to the "login.jsp" page
    And the system should display the message "Please log in to view your transaction history."