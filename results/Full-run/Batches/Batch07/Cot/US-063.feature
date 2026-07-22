# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, shipped
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For updating the shipping status, the admin must be logged in.
#    - If the order ID does not exist, an error message should be displayed.
#    - If the order has already been marked as shipped, an error message should indicate that the status cannot be modified.

Feature: Update Shipping Status of Orders

  Background:
    Given the admin is logged in
    And a "valid" order with ID "TR10001" exists

  Scenario: Successfully update the shipping status of an order
    When the admin updates the shipping status of order with ID "TR10001" to "1"
    Then the system should display the message "Shipping status updated successfully."
    And the order with ID "TR10001" should have status "1"

  Scenario: Attempt to update a non-existent order ID
    Given an order with ID "INVALID_ORDER_ID" does not exist
    When the admin attempts to update the shipping status of order with ID "INVALID_ORDER_ID" to "1"
    Then the system should display the message "Order does not exist."

  Scenario: Attempt to update the status of an already shipped order
    Given the order with ID "TR10001" has status "1"
    When the admin tries to update the shipping status of order with ID "TR10001" to "0"
    Then the system should display the message "Status cannot be modified for already shipped orders."