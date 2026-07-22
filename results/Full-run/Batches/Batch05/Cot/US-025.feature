# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: usercart
#      - Columns: username, prodid, quantity
#    - Table: product
#      - Columns: pid, pquantity
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For adding to cart:
#      - If (userName == null || password == null || usertype == null || !usertype.equalsIgnoreCase("customer")) then redirect to login.jsp
#      - If the quantity requested exceeds the available stock in the product table, show an error message regarding stock availability.
#      - If the cart is already full, show an error message regarding the cart limit.

Feature: Cart Management

  Scenario: Add product to cart successfully
    Given I am logged in as a customer
    And I am viewing a product page for product with ID "P20230423082243"
    When I select a quantity of 1 and click 'Add to Cart'
    Then the product should be added to my cart successfully
    And my cart should contain 1 unit(s) of "P20230423082243"

  Scenario: Attempt to add an out-of-stock product
    Given I am logged in as a customer
    And I am viewing a product page for product with ID "P20230423084144"
    When I select a quantity of 1 and click 'Add to Cart'
    Then I should see an error message regarding stock availability

  Scenario: Attempt to add a quantity that exceeds cart limit
    Given I am logged in as a customer
    And I am viewing a product page for product with ID "P20230423082243"
    When I select a quantity of 100 and click 'Add to Cart'
    Then I should see an error message regarding the cart limit