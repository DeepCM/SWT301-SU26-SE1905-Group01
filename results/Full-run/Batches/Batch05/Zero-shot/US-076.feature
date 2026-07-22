Feature: Cart Item Removal

  Scenario: Successfully remove an item from the cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer removes "APPLE iPhone 13 Pro (Graphite, 512 GB)" from their "cart"
    Then the customer's "cart" should be empty

  Scenario: Attempt to remove an item that isn't in the cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "HP Intel Core i5 11th Gen"
    When the customer removes "MOTOROLA G32 Mobile" from their "cart"
    Then the system should display the message "Item not found in the cart."

  Scenario: Attempt to remove an item from an empty cart
    Given the customer is logged in
    Given the customer's "cart" is empty
    When the customer attempts to remove "APPLE iPhone 13 Pro (Graphite, 512 GB)" from their "cart"
    Then the system should display the message "Your cart is empty."