# Thought Process
# The impacted database tables from the schema are:
# 1) usercart
#    - Columns: username, prodid, quantity
# 2) product
#    - Columns: pid, pquantity
#
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) For updating the cart quantity:
#    - If the quantity is less than 1, the item should be removed from the cart.
#    - If the quantity exceeds the available stock (pquantity in product table), an error message should be displayed.
#
# The scenarios derived from this analysis are:
# 1) Happy Path: User updates the quantity to a valid number that is within stock limits.
# 2) Negative Path: User sets the quantity to zero, which should remove the item from the cart.
# 3) Boundary Case: User attempts to set the quantity to a number exceeding the available stock, which should trigger an error message.

Feature: Update Cart Quantity
  As a registered user
  I want to update the quantity of a product in my cart
  So that it reflects my purchase intentions

  Background:
    Given the user is logged in
    And the user's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"

  Scenario: Successfully update cart quantity to a valid number
    When the user updates the quantity of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart to 1
    Then the user's cart should contain 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    Then the system should display the message "Cart updated successfully."

  Scenario: Remove item from cart when quantity is set to zero
    When the user updates the quantity of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart to 0
    Then the user's cart should be empty
    Then the system should display the message "Item removed from cart."

  Scenario: Display error message when quantity exceeds available stock
    Given a "product" with ID "P20230423084144" has "pquantity" of 1
    When the user updates the quantity of "MOTOROLA G32 Mobile" in their cart to 2
    Then the system should display the message "Insufficient stock available."