Feature: Cart Management

  Scenario: Happy Path - Remove a product from the cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
    When the customer removes "APPLE iPhone 13 Pro (Graphite, 512 GB)" from their "cart"
    Then the customer's "cart" should be empty
    Then the system should display the message "Your cart has been updated."

  Scenario: Negative Path - Attempt to remove a product not in the cart
    Given the customer is logged in
    Given the customer's "cart" is empty
    When the customer attempts to remove "HP Intel Core i5 11th Gen" from their "cart"
    Then the system should display the message "Product not found in your cart."

  Scenario: Boundary Case - Remove the last item from the cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit of "MOTOROLA G32 Mobile"
    When the customer removes "MOTOROLA G32 Mobile" from their "cart"
    Then the customer's "cart" should be empty
    Then the system should display the message "Your cart is now empty."