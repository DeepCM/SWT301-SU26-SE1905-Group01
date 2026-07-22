# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - Admin must be logged in to view inventory levels.
#    - If the inventory is empty, an appropriate message should be displayed.
#    - If a non-existent product is requested, an error message should be shown.

Feature: Inventory Management

  Scenario: Admin views current stock levels
    Given the admin is logged in
    When the admin requests to view current stock
    Then the admin should see a list of products with their stock levels

  Scenario: Admin attempts to view a non-existent product
    Given the admin is logged in
    When the admin checks details of a non-existent product
    Then the admin should see an error message

  Scenario: Admin views stock levels when inventory is empty
    Given the admin is logged in
    And a product with ID "nonexistent" does not exist
    When the admin views stock levels
    Then the admin should be informed that there are no products in stock