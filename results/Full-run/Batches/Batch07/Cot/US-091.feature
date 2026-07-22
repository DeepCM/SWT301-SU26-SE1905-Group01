# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, shipped
#    - Table: transactions
#      - Columns: transid, username, amount
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For canceling an order, the system must check if the order has already shipped (shipped = 1).
#    - If the order is shipped, the user should be redirected to an error page with a message indicating that the order cannot be canceled.
#    - If the order exists and is not shipped, the order can be successfully canceled, and the user should be redirected to a confirmation page.

Feature: Order Cancellation
  As a registered user
  I want to cancel an order
  So that I can change my mind about a purchase after placing the order

  Scenario: Successfully cancel an order
    Given a user has an order that can be canceled
    When the user chooses to cancel it
    Then the order is successfully canceled
    And the user should be redirected to the "order confirmation" page

  Scenario: Attempt to cancel a shipped order
    Given a user tries to cancel a shipped order
    When the user attempts this
    Then an error message is displayed
    And the user should be redirected to the "error" page

  Scenario: Attempt to cancel an order that does not exist
    Given a user tries to cancel an order that does not exist
    When the user attempts this
    Then an error message indicating the order is invalid is shown
    And the user should be redirected to the "error" page