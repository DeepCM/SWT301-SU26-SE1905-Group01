Feature: Cart Management

  Scenario: Remove a product from the cart successfully
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "P20230423082243"
    When the customer removes "P20230423082243" from their "cart"
    Then the customer's "cart" should be empty

  Scenario: Attempt to remove a product not in the cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "P20230423082243"
    When the customer removes "P20230423084144" from their "cart"
    Then the system should display the message "Item not found in cart"

  Scenario: Remove the last quantity of an item in the cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "P20230423084144"
    When the customer removes "P20230423084144" from their "cart"
    Then the customer's "cart" should be empty