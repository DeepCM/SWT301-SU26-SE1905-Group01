# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For updating product stock, the routing path is through UpdateProductSrv.java.
#      - Branch Condition: if (userType == null || !userType.equals("admin"))
#      - Branch Condition: if (pid does not exist)
#      - Branch Condition: if (new stock level < 0)

Feature: Update Stock Levels for Existing Products

  Background: 
    Given the admin is logged in
    And a "product" with ID "P20230423082243" exists
    And the "product" with ID "P20230423082243" has "pquantity" of 1000

  Scenario: Happy Path - Update stock with valid data
    When the admin updates the "product" with ID "P20230423082243" to have "pquantity" of 800
    Then the "product" with ID "P20230423082243" should have "pquantity" of 800
    Then the admin should be redirected to the "adminStock.jsp" page

  Scenario: Negative Path - Update stock with invalid product ID
    Given a "product" with ID "P999999" does not exist
    When the admin attempts to update the "product" with ID "P999999" to have "pquantity" of 500
    Then the system should display the message "Product ID doesn't exist"
    Then the admin should be redirected to the "adminStock.jsp" page

  Scenario: Boundary Case - Attempt to reduce stock below zero
    When the admin updates the "product" with ID "P20230423082243" to have "pquantity" of -10
    Then the system should display the message "Stock level cannot be negative"
    Then the admin should be redirected to the "adminStock.jsp" page