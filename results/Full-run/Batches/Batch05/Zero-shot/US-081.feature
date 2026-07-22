Feature: Cart Management

  Scenario: Successfully add a product to the cart
    Given the customer is logged in
    Given a "product" with ID "P20230423082243" exists
    When the customer adds 1 unit(s) of "product" to their "cart"
    Then the customer’s "cart" should contain 1 unit(s) of "product"
    Then the system should display the message "Product successfully added to cart."

  Scenario: Attempt to add a product with insufficient stock
    Given the customer is logged in
    Given a "product" with ID "P20230423084144" exists
    Given the "product" with ID "P20230423084144" has "pquantity" of 1
    When the customer adds 3 unit(s) of "product" to their "cart"
    Then the system should display the message "Insufficient stock available."

  Scenario: Attempt to add a product with zero quantity
    Given the customer is logged in
    Given a "product" with ID "P20230423082243" exists
    When the customer adds 0 unit(s) of "product" to their "cart"
    Then the system should display the message "Invalid quantity."