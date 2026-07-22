# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - Admin must be logged in to view inventory levels.
#    - If an internal error occurs while fetching product details, an error message should be displayed.
#    - If products are at low stock, alerts for low stock should be shown.

Feature: Inventory Management

  Scenario: Admin views product inventory successfully
    Given the admin is logged in
    When the admin views product inventory
    Then the inventory levels for products are displayed accurately

  Scenario: Admin encounters an error while fetching product details
    Given the admin is logged in
    When an internal error occurs while fetching product details
    Then an error message is displayed

  Scenario: Admin views inventory with products at low stock
    Given the admin is logged in
    When the inventory levels are displayed
    Then alerts for low stock are shown