# Thought Process
# The impacted database tables for this user story are:
# 1) usercart: This table will be affected as it stores the products in the user's cart.
#    - Columns: username, prodid, quantity
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) For removing a product from the cart:
#    - If the user is not logged in or the product is not in the cart, the user should be redirected to login.jsp or an error message should be displayed.
#    - If the user tries to remove a product that is not in their cart, an error message should indicate that the product is not present.
#    - If the user tries to remove a product with zero quantity, the system should not change the cart.
# 
# The scenarios derived from this analysis are:
# 1) Happy Path: The user successfully removes a product from their cart.
# 2) Negative Path: The user attempts to remove a product that is not in their cart and receives an error message.
# 3) Boundary Case: The user attempts to remove a product that has already been removed, and the cart remains unchanged.

Feature: Cart Management
  As a customer
  I want to remove products from my cart
  So that I can adjust my order

  Background:
    Given the customer is logged in
    And the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"

  Scenario: Successfully remove a product from the cart
    When the customer removes "APPLE iPhone 13 Pro (Graphite, 512 GB)" from their cart
    Then the customer's cart should be empty
    And the system should display the message "Product removed from cart"

  Scenario: Attempt to remove a product not in the cart
    Given the customer's cart does not contain "HP Intel Core i5 11th Gen"
    When the customer attempts to remove "HP Intel Core i5 11th Gen" from their cart
    Then the system should display the message "Product not present in cart"

  Scenario: Attempt to remove a product that has already been removed
    Given the customer has already removed "APPLE iPhone 13 Pro (Graphite, 512 GB)" from their cart
    When the customer clicks remove on "APPLE iPhone 13 Pro (Graphite, 512 GB)" again
    Then the customer's cart should contain 0 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    And the system should display the message "Product already removed"