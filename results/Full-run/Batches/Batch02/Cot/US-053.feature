# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For adding a product:
#      - Routes to: login.jsp if (userType == null || !userType.equals("admin"))
#      - Routes to: login.jsp if (userName == null || password == null)

Feature: Product Management - Add Product

  Scenario: Successfully add a product
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423099999"
    Then the "product" with ID "P20230423099999" should exist

  Scenario: Fail to add a product due to existing product ID
    Given a "product" with ID "P20230423082243" exists
    When the admin creates a "product" with ID "P20230423082243"
    Then the system should display the message "Product ID already exists"

  Scenario: Fail to add a product due to missing required fields
    Given the admin is logged in
    When the admin creates a "product" with ID "P20230423099998"
    Then the system should display the message "Missing required product fields"