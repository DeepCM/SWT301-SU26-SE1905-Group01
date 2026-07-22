# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, pquantity
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - Admin must be logged in to access the inventory page (adminStock.jsp).
#    - If the inventory data cannot be retrieved, an error message should be displayed.
#    - If all products are out of stock, a message should indicate no products are available.

Feature: Inventory Management

  Scenario: Admin views inventory levels successfully
    Given the admin is logged in
    When the admin navigates to the inventory page
    Then all products should show their stock levels

  Scenario: Admin encounters an error retrieving inventory data
    Given the admin is logged in
    When the inventory data cannot be retrieved
    Then an error message should be displayed

  Scenario: Admin views inventory with all products out of stock
    Given the admin is logged in
    When all products are out of stock
    Then a message should indicate no products are available