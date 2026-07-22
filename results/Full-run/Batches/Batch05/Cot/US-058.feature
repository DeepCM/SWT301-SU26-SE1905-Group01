# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: usercart
#      - Columns: username, prodid, quantity
# 
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For removing a product from the cart, the relevant servlet is not explicitly mentioned, but it can be inferred that the action would involve checking if the product exists in the user's cart.
#    - If the product is not in the cart, an error message should be displayed.
#    - If the product is in the cart, it should be removed, and the cart should update accordingly.
#    - If the last item is removed, the user should be notified that the cart is now empty.

Feature: Cart Management
  As a customer
  I want to remove a product from my cart
  So that I can update my selections

  Background:
    Given the customer is logged in
    And the customer has "2" unit(s) of "P20230423082243" in their cart

  Scenario: Happy Path - Remove a product from the cart
    When the customer removes "P20230423082243" from their cart
    Then the customer should see the message "Product removed from cart"
    And the customer's cart should be empty

  Scenario: Negative Path - Attempt to remove a product not in the cart
    Given the customer has "0" unit(s) of "P20230423084144" in their cart
    When the customer attempts to remove "P20230423084144" from their cart
    Then the customer should see the message "Error: Product not found in cart"

  Scenario: Boundary Case - Remove the last item from the cart
    Given the customer has "1" unit(s) of "P20230423082243" in their cart
    When the customer removes "P20230423082243" from their cart
    Then the customer should see the message "Your cart is now empty"