Feature: Cart Management

  Scenario: Happy Path - Remove product from cart
    Given the customer is logged in
    Given the customer's cart contains 2 units of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer removes "APPLE iPhone 13 Pro (Graphite, 512 GB)" from their cart
    Then the customer's cart should contain 0 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    Then the system should display the message "Product removed from cart"
  
  Scenario: Negative Path - Attempt to remove a product not in cart
    Given the customer is logged in
    Given the customer's cart contains 1 unit of "HP Intel Core i5 11th Gen"
    When the customer attempts to remove "MOTOROLA G32 Mobile" from their cart
    Then the system should display the message "Product not present in cart"

  Scenario: Boundary Case - Attempt to remove a product that has already been removed
    Given the customer is logged in
    Given the customer's cart contains 0 unit(s) of "MOTOROLA G32 Mobile"
    When the customer clicks remove "MOTOROLA G32 Mobile" from their cart
    Then the customer's cart should remain unchanged
    Then the system should display the message "Product not present in cart"