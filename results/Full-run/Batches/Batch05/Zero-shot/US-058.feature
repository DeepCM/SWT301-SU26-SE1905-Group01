Feature: Cart Management

  Scenario: Happy Path - Remove product from cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "P20230423082243"
    When the customer removes "P20230423082243" from their "cart"
    Then the customer's "cart" should be empty

  Scenario: Negative Path - Attempt to remove product not in cart
    Given the customer is logged in
    Given the customer's "cart" is empty
    When the customer removes "P20230423084144" from their "cart"
    Then the system should display the message "Product not found in cart"

  Scenario: Boundary Case - Remove the last item from cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "P20230423084144"
    When the customer removes "P20230423084144" from their "cart"
    Then the system should display the message "Your cart is now empty"