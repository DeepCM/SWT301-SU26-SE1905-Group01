# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For updating product information, the routing path is through UpdateProductSrv.java.
#      - Branch Condition: if (userType == null || !userType.equals("admin")) routes to login.jsp
#      - Branch Condition: if (userType == null || !userType.equals("admin")) routes to login.jsp (duplicate condition)
#      - The admin must be logged in to access the update functionality.
#      - If the product ID does not exist, an error message should be displayed.
#      - If no details are changed, the system should prompt that no changes were made.

Feature: Update Product Information in Inventory

  Background:
    Given the admin is logged in

  Scenario: Successfully update product information
    Given a "product" with ID "P20230423082243" exists
    When the admin updates the "product" with ID "P20230423082243" to have "pname" as "Updated iPhone" and "pprice" as 130000.00
    Then the "product" with ID "P20230423082243" should have "pname" of "Updated iPhone"
    And the "product" with ID "P20230423082243" should have "pprice" of 130000.00

  Scenario: Attempt to update with an invalid product ID
    Given the "product" with ID "InvalidID" does not exist
    When the admin tries to update the "product" with ID "InvalidID" to have "pname" as "New Name"
    Then the system should display the message "Error: Product ID does not exist."

  Scenario: Submit without changing any details
    Given a "product" with ID "P20230423082243" exists
    When the admin submits the update for the "product" with ID "P20230423082243" without changing any details
    Then the system should display the message "No changes made."