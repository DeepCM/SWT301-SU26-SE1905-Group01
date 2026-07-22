# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - The admin views shipped orders through the shippedItems.jsp page.
#    - There are no specific conditions for viewing shipped orders, but the admin must be logged in.
#    - If there are no shipped orders, a message "No shipped orders available." should be displayed.
#    - If filters are applied and no orders match, a corresponding message should be displayed.

Feature: View Shipped Orders

  Background: 
    Given the admin is logged in

  Scenario: View all shipped orders
    Given I am on the shipped orders page
    When I request to view the list
    Then I should see all shipped orders

  Scenario: No shipped orders available
    Given there are no shipped orders
    When I refresh the content
    Then I should see "No shipped orders available."

  Scenario: No matching orders after applying filters
    Given I apply filters and there are no matching orders
    Then I should see a corresponding message on the page