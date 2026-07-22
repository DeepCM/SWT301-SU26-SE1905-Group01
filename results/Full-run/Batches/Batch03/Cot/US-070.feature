# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For adding a product, the routing path is through AddProductSrv.java.
#      - Branch Condition: if (userType == null || !userType.equals("admin")) routes to login.jsp.
#      - Branch Condition: else if (userName == null || password == null) routes to login.jsp.
#    - The successful addition of a product requires all necessary details to be provided.

Feature: Add New Products to Inventory
  As an Admin
  I want to add new products to the inventory
  So that they can be available for purchase

  Background:
    Given the admin is logged in

  Scenario: Successfully adding a new product
    Given a "product" with ID "P20230423099999" does not exist
    When the admin creates a "product" with ID "P20230423099999"
    Then the "product" with ID "P20230423099999" should exist

  Scenario: Failing to add a product with an existing ID
    Given a "product" with ID "P20230423082243" exists
    When the admin creates a "product" with ID "P20230423082243"
    Then the system should display the message "Product ID already exists."

  Scenario: Failing to add a product with empty required fields
    Given the admin provides all necessary details
    When the admin submits the new product form with empty required fields
    Then the system should display the message "Required fields must be filled."