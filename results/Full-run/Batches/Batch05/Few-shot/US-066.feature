Feature: Shopping Cart Management

  Scenario: Add product to cart successfully
    Given the customer is logged in
    Given a "product" with ID "P20230423082243" exists
    Given the "product" with ID "P20230423082243" has "pquantity" of 1000
    When the customer adds 1 unit of "product" with ID "P20230423082243" to their "cart"
    Then the customer should see the message "Product added to cart successfully."
    Then the customer’s "cart" should contain 1 unit(s) of "product" with ID "P20230423082243"

  Scenario: Attempt to add out of stock product to cart
    Given the customer is logged in
    Given a "product" with ID "P20230423084144" exists
    Given the "product" with ID "P20230423084144" has "pquantity" of 0
    When the customer tries to add 1 unit of "product" with ID "P20230423084144" to their "cart"
    Then the customer should see the message "Product is out of stock."

  Scenario: Attempt to add more items than available stock
    Given the customer is logged in
    Given a "product" with ID "P20230423082243" exists
    Given the "product" with ID "P20230423082243" has "pquantity" of 1000
    When the customer tries to add 1500 units of "product" with ID "P20230423082243" to their "cart"
    Then the customer should see the message "You can only add 1000 units of this product."
    Then the customer’s "cart" should contain 1000 unit(s) of "product" with ID "P20230423082243"