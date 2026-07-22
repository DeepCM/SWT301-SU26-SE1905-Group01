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
# - Happy Path: Valid product and quantity added to cart.
# - Negative Path: Attempt to add quantity greater than available stock.
# - Boundary Case: Attempt to add zero quantity of a product.

Feature: Cart Management

  Scenario: Add a valid product to the cart
    Given the customer is logged in
    And a "product" with ID "P20230423082243" exists
    And the customer's "usercart" is empty
    When the customer adds 2 unit(s) of "product" to their "cart"
    Then the customer's "cart" should contain 2 unit(s) of "product"
    Then the system should display the message "Product added to cart successfully."

  Scenario: Attempt to add a quantity greater than available stock
    Given the customer is logged in
    And a "product" with ID "P20230423084144" exists
    And the customer's "usercart" is empty
    When the customer adds 2 unit(s) of "product" to their "cart"
    Then the system should display the message "Insufficient stock available."

  Scenario: Attempt to add zero quantity of a product
    Given the customer is logged in
    And a "product" with ID "P20230423082243" exists
    And the customer's "usercart" is empty
    When the customer adds 0 unit(s) of "product" to their "cart"
    Then the system should display the message "Quantity must be greater than zero."