# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: usercart
#      - Columns: username, prodid, quantity
#    - Table: product
#      - Columns: pid, pquantity
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For adding to cart (AddtoCart.java):
#      - Branch Condition: if (userName == null || password == null || usertype == null || !usertype.equalsIgnoreCase("customer"))
# 
# Derived scenarios:
# - Happy Path: User is logged in, selects a product with sufficient stock, and adds it to the cart.
# - Negative Path: User is logged in, selects a product that is out of stock, and attempts to add it to the cart.
# - Boundary Case: User is logged in, attempts to add a product with a negative quantity, and receives an error message.

Feature: Cart Management
  As a customer
  I want to add products to my cart
  So that I can purchase them later

  Background:
    Given the customer is logged in

  Scenario: Add product to cart successfully
    Given the product with ID "P20230423082243" exists
    And the product with ID "P20230423082243" has "pquantity" of 1000
    When the customer adds 2 unit(s) of "P20230423082243" to their "cart"
    Then the customer should be redirected to the "cartDetails.jsp" page
    And the customer’s "cart" should contain 2 unit(s) of "P20230423082243"

  Scenario: Attempt to add out of stock product to cart
    Given the product with ID "P20230423084144" exists
    And the product with ID "P20230423084144" has "pquantity" of 0
    When the customer adds 1 unit(s) of "P20230423084144" to their "cart"
    Then the system should display the message "The product is unavailable."

  Scenario: Attempt to add negative quantity to cart
    Given the product with ID "P20230423082243" exists
    When the customer adds -1 unit(s) of "P20230423082243" to their "cart"
    Then the system should display the message "Quantity must be a positive integer."