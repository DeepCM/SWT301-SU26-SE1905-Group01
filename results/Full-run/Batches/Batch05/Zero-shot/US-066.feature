Feature: Shopping Cart Management

  Scenario: Add product to cart successfully
    Given the customer is logged in
    Given a "product" with ID "P20230423082243" exists
    When the customer adds 1 unit of "product" to their "cart"
    Then the customer should see the message "Product added to cart successfully."

  Scenario: Attempt to add out of stock product to cart
    Given the customer is logged in
    Given a "product" with ID "P20230423084144" does not exist
    When the customer tries to add 1 unit of "product" to their "cart"
    Then the customer should see the message "Product is out of stock."

  Scenario: Attempt to add more items than available stock
    Given the customer is logged in
    Given the customer’s "cart" is empty
    Given the "product" with ID "P20230423082243" has "pquantity" of 1
    When the customer tries to add 2 units of "product" to their "cart"
    Then the customer should see the message "You can only add 1 unit of this product to your cart."