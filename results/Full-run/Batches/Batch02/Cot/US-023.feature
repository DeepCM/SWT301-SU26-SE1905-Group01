# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For adding a product, the routing path is through AddProductSrv.java.
#      - Branch Condition: if (userType == null || !userType.equals("admin")) routes to login.jsp
#      - Branch Condition: else if (userName == null || password == null) routes to login.jsp
#    - The success path leads to a confirmation message upon successful addition of a product.
#    - The negative path checks for existing product IDs and prompts an error message if a duplicate is found.
#    - The boundary case checks for empty required fields and prompts the user to fill them in.

Feature: Product Management - Add New Products

  Background:
    Given the admin is logged in

  Scenario: Successfully add a new product
    Given I am on the add product page
    When I fill in valid product details with ID "P20230423099999", name "New Product", type "gadget", info "A new gadget", price 99.99, and quantity 100
    Then I should see a success message confirming the addition

  Scenario: Attempt to add a product with an existing product ID
    Given I am on the add product page
    When I fill in product details with existing ID "P20230423082243", name "Duplicate Product", type "gadget", info "A duplicate gadget", price 99.99, and quantity 100
    Then I should see an error message regarding duplicate product ID

  Scenario: Attempt to add a product with missing required fields
    Given I am on the add product page
    When I submit the form with missing required fields
    Then I should see a message prompting to fill them in