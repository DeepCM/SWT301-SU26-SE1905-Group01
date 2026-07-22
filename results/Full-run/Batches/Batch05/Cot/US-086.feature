# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: usercart
#      - Columns: username, prodid, quantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For removing a product from the cart, the relevant servlet is UpdateToCart.java.
#      - Branch Condition: if (userName == null || password == null)
#    - The user must be logged in to remove an item from the cart.
#    - If the product is not in the user's cart, an error message should be displayed.
#    - If the user attempts to remove all items from the cart, the cart should be emptied successfully.

Feature: Cart Management
  As a registered user
  I want to remove products from my cart if I change my mind about a purchase

  Background:
    Given a customer is logged in
    And a customer has products in their cart

  Scenario: Successfully remove an item from the cart
    When the customer removes an item from their cart
    Then the item should be successfully removed from the cart

  Scenario: Attempt to remove a product not in the cart
    Given a product with ID "P20230423084144" is not in the customer's cart
    When the customer attempts to remove the product from their cart
    Then an error message is displayed

  Scenario: Empty the cart
    When the customer attempts to remove all items from their cart
    Then the cart should be emptied successfully