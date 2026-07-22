# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - Admin must be logged in to access the inventory management features.
#    - If the admin is not logged in and attempts to access the inventory page, they will be redirected to login.jsp.
#    - If the admin searches for a non-existent product, an error message should be displayed.

Feature: Inventory Management

  Scenario: Admin views inventory levels
    Given the admin is logged in
    When the admin navigates to the inventory page
    Then the inventory levels are displayed

  Scenario: Admin tries to access inventory without being logged in
    Given the admin is not logged in
    When the admin attempts to access the inventory page
    Then the admin should be redirected to the "login" page

  Scenario: Admin views inventory details for a non-existent product
    Given the product with ID "non_existent_product" does not exist
    When the admin searches for "non_existent_product"
    Then the system should display the message "Product not found"