Feature: Cart Management

  Scenario: Successfully remove an item from the cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer removes "APPLE iPhone 13 Pro (Graphite, 512 GB)" from their "cart"
    Then the customer's "cart" should be empty

  Scenario: Attempt to remove a product not in the cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "HP Intel Core i5 11th Gen"
    When the customer removes "MOTOROLA G32 Mobile" from their "cart"
    Then the system should display the message "Error: Product not found in cart."

  Scenario: Successfully empty the cart
    Given the customer is logged in
    Given the customer's "cart" contains 2 unit(s) of "LED Smart Google TV"
    When the customer removes "LED Smart Google TV" from their "cart"
    And the customer confirms to empty the cart
    Then the customer's "cart" should be empty