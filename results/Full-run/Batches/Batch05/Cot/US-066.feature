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
#      - If the product ID is invalid or does not exist, the user should receive an error message.
#      - If the requested quantity exceeds the available stock, the user should only be able to add the available quantity to the cart.
#      - If the product is in stock, a confirmation message should be displayed.

Feature: Shopping Cart Management

  Scenario: User adds a product to the cart successfully
    Given the customer is logged in
    And a "product" with ID "P20230423082243" exists
    And the "product" with ID "P20230423082243" has "pquantity" of 1000
    When the customer adds 1 unit of "product" with ID "P20230423082243" to their "usercart"
    Then the customer should see the message "Product added to cart successfully."
    And the customer's "usercart" should contain 1 unit(s) of "product" with ID "P20230423082243"

  Scenario: User tries to add a product that is out of stock
    Given the customer is logged in
    And a "product" with ID "P20230423084144" exists
    And the "product" with ID "P20230423084144" has "pquantity" of 0
    When the customer tries to add 1 unit of "product" with ID "P20230423084144" to their "usercart"
    Then the customer should see the message "Product is out of stock."

  Scenario: User tries to add more items than available stock
    Given the customer is logged in
    And a "product" with ID "P20230423082243" exists
    And the "product" with ID "P20230423082243" has "pquantity" of 1000
    When the customer tries to add 2000 units of "product" with ID "P20230423082243" to their "usercart"
    Then the customer should see the message "You can only add 1000 units of this product."
    And the customer's "usercart" should contain 1000 unit(s) of "product" with ID "P20230423082243"

  Scenario: User attempts to add a product with an invalid product ID
    Given the customer is logged in
    When the customer tries to add 1 unit of "product" with ID "INVALID_ID" to their "usercart"
    Then the customer should see the message "Invalid product ID."