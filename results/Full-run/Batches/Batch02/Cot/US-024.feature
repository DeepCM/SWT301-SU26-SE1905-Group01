# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For updating a product, the routing path is through updateProduct.jsp which submits to UpdateProductSrv.java.
#    - The conditional checks for the UpdateProductSrv.java are:
#      - if (userType == null || !userType.equals("admin")): Redirects to login.jsp if the user is not an admin.
#      - if (productId does not exist): Returns an error message if the product ID is not found.
#      - if (price <= 0): Returns an error message if the price is not greater than zero.

Feature: Update Product Details
  As an admin
  I want to update product details
  So that the product information remains accurate

  Background:
    Given the admin is logged in
    And a "product" with ID "P20230423082243" exists

  Scenario: Successfully updating product details
    Given I am on the update product page
    When I enter valid product details with ID "P20230423082243", name "APPLE iPhone 13 Pro", type "mobile", info "Updated info", price 130000.00, and quantity 900
    And I submit the update form
    Then I should see a success message indicating that the update was successful

  Scenario: Attempting to update a non-existent product
    Given I am on the update product page
    When I enter valid product details with ID "P99999999999", name "Non-existent Product", type "mobile", info "This product does not exist", price 1000.00, and quantity 10
    And I submit the update form
    Then I should see an error message stating "Product not found"

  Scenario: Submitting with an invalid price format
    Given I am on the update product page
    When I enter valid product details with ID "P20230423082243", name "APPLE iPhone 13 Pro", type "mobile", info "Updated info", price 0.00, and quantity 900
    And I submit the update form
    Then I should see an error indicating that the price must be greater than zero