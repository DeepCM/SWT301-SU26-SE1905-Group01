# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: usercart
#      - Columns: username, prodid, quantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For removing an item from the cart, the relevant servlet is UpdateToCart.java.
#      - Branch Condition: if (userName == null || password == null)
#      - This indicates that if the user is not logged in, they will be redirected to login.jsp.
#      - If the item is not in the cart, an error message should be displayed.
#      - If the cart is empty, a message indicating the cart is empty should be displayed.

Feature: Cart Item Removal
  As a Registered User
  I want to remove items from my cart
  So I can adjust my selections

  Background:
    Given the user is logged in
    And the user's cart contains 1 unit of "APPLE iPhone 13 Pro (Graphite, 512 GB)"

  Scenario: Successfully removing an item from the cart
    When the user removes "APPLE iPhone 13 Pro (Graphite, 512 GB)" from their cart
    Then the user should be redirected to the "cartDetails.jsp" page
    And the user's cart should be empty

  Scenario: Attempting to remove an item that isn't in the cart
    Given the user has 1 unit of "HP Intel Core i5 11th Gen" in their cart
    When the user tries to remove "MOTOROLA G32 Mobile" from their cart
    Then the system should display the message "Item not found in the cart."

  Scenario: Attempting to remove an item when the cart is empty
    Given the user's cart is empty
    When the user attempts to remove "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    Then the system should display the message "Your cart is empty."