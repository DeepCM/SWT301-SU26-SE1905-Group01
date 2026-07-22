# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: usercart
#      - Columns: username, prodid, quantity
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For removing a product from the cart, the relevant servlet is not explicitly defined, but the action is implied to be handled by the AddtoCart or UpdateToCart servlets.
#    - The routing condition for removing a product is not directly specified, but it can be inferred that if the product is not in the user's cart, an error message should be displayed.
#    - If the user attempts to remove a product that is not in the cart, the system should respond with an error message: "Item not found in cart".
#    - If the user removes the last quantity of a product, the product should be entirely removed from the cart.

Feature: Cart Management
  As a registered user
  I want to remove products from my cart
  So that I can adjust my selections

  Background:
    Given a "guest" with ID "guest@gmail.com" exists
    And the "guest" has 2 unit(s) of "P20230423082243" in their "cart"

  Scenario: Successfully remove a product from the cart
    Given the "guest" has a product in their "cart"
    When the "guest" removes "P20230423082243" from their "cart"
    Then the "guest"'s "cart" should be empty

  Scenario: Attempt to remove a product not in the cart
    Given the "guest" has a product in their "cart"
    When the "guest" attempts to remove "P20230423084144" from their "cart"
    Then the system should display the message "Item not found in cart"

  Scenario: Remove the last quantity of an item in the cart
    Given the "guest" has 1 unit(s) of "P20230423082243" in their "cart"
    When the "guest" removes "P20230423082243" from their "cart"
    Then the "guest"'s "cart" should be empty