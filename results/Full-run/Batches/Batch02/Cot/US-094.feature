# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype, pinfo, pprice, pquantity
#    - Table: orders
#      - Columns: orderid, prodid, quantity, amount, shipped
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For the RemoveProductSrv.java servlet:
#      - Branch Condition: if (userType == null || !userType.equals("admin")) -> Redirect to login.jsp
#      - Branch Condition: else if (userName == null || password == null) -> Redirect to login.jsp
#    - The admin must be logged in to delete a product.
#    - If the product is part of an open order, an error message should be displayed.
#    - If the product does not exist, a notification should indicate that the product cannot be found.

Feature: Product Deletion by Admin
  As an admin
  I want to delete products from the inventory that are no longer available
  So that I can manage the product listings effectively

  Background:
    Given an admin is logged in

  Scenario: Successfully delete an available product
    Given a "product" with ID "P20230423084143" exists
    When the admin removes the "product" with ID "P20230423084143"
    Then the "product" with ID "P20230423084143" should not exist

  Scenario: Attempt to delete a product that is part of an open order
    Given a "product" with ID "P20230423082243" exists
    And an order with ID "TR10001" contains the "product" with ID "P20230423082243"
    When the admin removes the "product" with ID "P20230423082243"
    Then the system should display the message "Cannot delete product as it is part of an open order"

  Scenario: Attempt to delete a product that does not exist
    Given a "product" with ID "P20230423099999" does not exist
    When the admin removes the "product" with ID "P20230423099999"
    Then the system should display the message "Product cannot be found"