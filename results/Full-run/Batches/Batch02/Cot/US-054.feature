# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - UpdateProductSrv.java
#      - Routes to: login.jsp
#        - Branch Condition: if (userType == null || !userType.equals("admin"))
#      - Routes to: login.jsp
#        - Branch Condition: if (userType == null || !userType.equals("admin"))

Feature: Update Product Details
  As an admin
  I want to update product details
  So that I can correct or modify product info

  Background:
    Given the admin is logged in
    And a "product" with ID "P20230423082243" exists

  Scenario: Successfully update product details
    Given valid updated product details for product with ID "P20230423082243"
    When the admin updates the "product" with ID "P20230423082243"
    Then the admin should receive a success notification

  Scenario: Attempt to update a non-existent product
    Given a "product" with ID "P999999999" does not exist
    When the admin tries to update the "product" with ID "P999999999"
    Then the admin should see an error indicating the product is not found

  Scenario: Attempt to update with invalid data
    Given invalid price format for product with ID "P20230423082243"
    When the admin attempts to update the "product" with ID "P20230423082243"
    Then the admin should see an input validation error