Feature: Cart Management

  Scenario: Successfully adding a product to the cart
    Given the customer is logged in
    And a "product" with ID "P20230423082243" exists
    When the customer adds 1 unit of "product" to their "cart"
    Then the customer’s "cart" should contain 1 unit(s) of "product"
    Then the system should display the message "Product successfully added to cart."

  Scenario: Attempting to add a product with insufficient stock
    Given the customer is logged in
    And a "product" with ID "P20230423084144" exists
    And the "product" with ID "P20230423084144" has "pquantity" of 0
    When the customer adds 1 unit of "product" to their "cart"
    Then the system should display the message "Insufficient stock available."

  Scenario: Attempting to add a product with zero quantity
    Given the customer is logged in
    And a "product" with ID "P20230423082243" exists
    When the customer adds 0 unit(s) of "product" to their "cart"
    Then the system should display the message "Please specify a valid quantity."