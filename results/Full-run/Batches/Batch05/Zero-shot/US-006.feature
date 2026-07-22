Feature: Cart Management

  Scenario: Remove product from cart
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "P20230423082243"
    When the customer removes "P20230423082243" from their "cart"
    Then the customer's "cart" should be empty

  Scenario: Attempt to remove a product not in cart
    Given the customer is logged in
    Given the customer's "cart" is empty
    When the customer removes "P20230423084144" from their "cart"
    Then the system should display the message "The product is not present in the cart."

  Scenario: Attempt to remove a product that has already been removed
    Given the customer is logged in
    Given the customer's "cart" contains 1 unit(s) of "P20230423082243"
    When the customer removes "P20230423082243" from their "cart"
    And the customer removes "P20230423082243" from their "cart"
    Then the customer's "cart" should be empty