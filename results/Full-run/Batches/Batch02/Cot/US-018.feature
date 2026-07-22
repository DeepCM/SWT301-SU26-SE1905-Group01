# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
#    - Table: user
#      - Columns: email, name
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - The admin must be logged in to access the order search functionality.
#    - If the search query returns no orders, an alert should be displayed to the admin.
#    - If the admin does not have permission to access certain orders, a denial notification should be shown.

Feature: Admin Order Search
  As an admin
  I want to search through customer orders
  So that I can manage their requests effectively

  Background:
    Given the admin is logged in

  Scenario: Successful order search
    Given the admin inputs a customer name or order ID
    When the admin searches for orders
    Then the relevant orders should be displayed

  Scenario: No orders found
    Given the admin inputs a search query that returns no orders
    When the admin searches for orders
    Then the system should display the message "No orders found matching your search."

  Scenario: Insufficient permissions
    Given the admin attempts to search orders without proper permissions
    When the admin searches for orders
    Then the system should display the message "You do not have permission to access these orders."