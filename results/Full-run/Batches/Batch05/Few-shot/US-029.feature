Feature: Cart Management

  Scenario: Happy Path - Remove a product from the cart
    Given the customer is logged in
    Given the customer's cart contains 1 unit of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer removes "APPLE iPhone 13 Pro (Graphite, 512 GB)" from their cart
    Then the customer's cart should be empty
    Then the system should display the message "Product removed successfully"

  Scenario: Negative Path - Attempt to remove a product not in the cart
    Given the customer is logged in
    Given the customer's cart contains 1 unit of "HP Intel Core i5 11th Gen"
    When the customer attempts to remove "MOTOROLA G32 Mobile" from their cart
    Then the system should display the message "Item not found in cart"

  Scenario: Boundary Case - Remove the last quantity of an item in the cart
    Given the customer is logged in
    Given the customer's cart contains 1 unit of "LED Smart Google TV"
    When the customer removes "LED Smart Google TV" from their cart
    Then the customer's cart should be empty
    Then the system should display the message "Product removed successfully"