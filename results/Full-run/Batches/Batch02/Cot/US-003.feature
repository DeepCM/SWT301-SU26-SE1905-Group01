# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For adding a product:
#      - Routes to: login.jsp if (userType == null || !userType.equals("admin"))
#      - Routes to: login.jsp if (userName == null || password == null)

Feature: Product Management - Add New Products

  Background:
    Given the admin is logged in

  Scenario: Successfully add a new product to the catalog
    Given a "product" with ID "P20230423099999" does not exist
    When the admin creates a "product" with ID "P20230423099999"
    Then the "product" with ID "P20230423099999" should exist

  Scenario: Attempt to add a product with an existing product ID
    Given a "product" with ID "P20230423082243" exists
    When the admin creates a "product" with ID "P20230423082243"
    Then the system should display the message "Product ID already exists"

  Scenario: Attempt to add a product with missing required fields
    Given a "product" with ID "P20230423099998" does not exist
    When the admin creates a "product" with ID "P20230423099998"
    Then the system should display the message "Product name is required"