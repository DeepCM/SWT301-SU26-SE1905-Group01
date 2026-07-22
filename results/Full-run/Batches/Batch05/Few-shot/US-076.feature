Feature: Cart Item Removal

  Scenario: Successfully remove an item from the cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer removes "APPLE iPhone 13 Pro (Graphite, 512 GB)" from their "cart"
    Then the customer's "cart" should be empty
    Then the system should display the message "Item removed successfully."

  Scenario: Attempt to remove an item not in the cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "HP Intel Core i5 11th Gen"
    When the customer tries to remove "MOTOROLA G32 Mobile" from their "cart"
    Then the system should display the message "Item not found in the cart."

  Scenario: Attempt to remove an item from an empty cart
    Given the customer is logged in
    Given the customer's "cart" is empty
    When the customer attempts to remove "APPLE iPhone 13 Pro (Graphite, 512 GB)" from their "cart"
    Then the system should display the message "Your cart is empty."