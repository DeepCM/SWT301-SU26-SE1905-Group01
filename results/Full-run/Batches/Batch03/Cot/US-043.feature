# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For updating product details, the routing path is through updateProduct.jsp which submits to UpdateProductSrv.java.
#    - The conditional checks for UpdateProductSrv.java are not explicitly defined in the provided architecture map, but it is implied that if the product ID is invalid or required fields are blank, appropriate error messages should be displayed.

Feature: Update Product Details
  As an admin
  I want to update product details
  So that the information remains accurate

  Background:
    Given the admin is logged in
    And a "product" with ID "P20230423082243" exists

  Scenario: Successfully update product details
    When the admin updates the "product" with ID "P20230423082243" to have name "Updated iPhone" and price 130000.00
    Then the "product" with ID "P20230423082243" should have "pname" of "Updated iPhone"
    And the "product" with ID "P20230423082243" should have "pprice" of 130000.00

  Scenario: Attempt to update a non-existing product
    Given the "product" with ID "P999999" does not exist
    When the admin updates the "product" with ID "P999999" to have name "Non-existing Product" and price 10000.00
    Then the system should display the message "Product does not exist"

  Scenario: Attempt to update product with empty fields
    When the admin updates the "product" with ID "P20230423082243" to have name "" and price ""
    Then the system should display the message "Required fields cannot be empty"