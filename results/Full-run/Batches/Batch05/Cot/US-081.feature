# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: usercart
#      - Columns: username, prodid, quantity
#    - Table: product
#      - Columns: pid, pquantity
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For adding a product to the cart, the AddtoCart servlet checks:
#      - if (userName == null || password == null || usertype == null || !usertype.equalsIgnoreCase("customer"))
#    - For edge cases:
#      - User adds more products than available in stock: Check if the requested quantity exceeds pquantity in the product table.
#      - User attempts to add an empty product: Check if the product ID is null or empty.

Feature: Cart Management

  Scenario: Successfully add a product to the cart
    Given the customer is logged in
    And a "product" with ID "P20230423082243" exists
    And the customer's "usercart" is empty
    When the customer adds 1 unit of "product" to their "cart"
    Then the customer's "cart" should contain 1 unit(s) of "product"
    And the system should display the message "Product successfully added to cart."

  Scenario: Attempt to add a product with insufficient stock
    Given the customer is logged in
    And a "product" with ID "P20230423084144" exists
    And the "product" with ID "P20230423084144" has "pquantity" of 1
    When the customer adds 3 units of "product" to their "cart"
    Then the system should display the message "Insufficient stock available."

  Scenario: Attempt to add a product with zero quantity
    Given the customer is logged in
    And a "product" with ID "P20230423082243" exists
    When the customer adds 0 units of "product" to their "cart"
    Then the system should display the message "Quantity must be greater than zero."