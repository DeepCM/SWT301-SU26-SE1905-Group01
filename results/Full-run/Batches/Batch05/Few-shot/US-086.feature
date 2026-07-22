Feature: Cart Management

  Scenario: Successfully remove an item from the cart
    Given the customer is logged in
    Given the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer removes "APPLE iPhone 13 Pro (Graphite, 512 GB)" from their cart
    Then the customer's cart should contain 0 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    Then the system should display the message "Item successfully removed from the cart."

  Scenario: Attempt to remove a product not in the cart
    Given the customer is logged in
    Given the customer's cart contains 1 unit of "HP Intel Core i5 11th Gen"
    When the customer removes "MOTOROLA G32 Mobile" from their cart
    Then the system should display the message "Error: Item not found in the cart."

  Scenario: Successfully empty the cart
    Given the customer is logged in
    Given the customer's cart contains 3 units of "LED Smart Google TV"
    When the customer attempts to remove all items from their cart
    Then the customer's cart should be empty
    Then the system should display the message "Cart emptied successfully."