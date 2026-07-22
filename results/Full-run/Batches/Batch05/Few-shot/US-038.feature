Feature: Cart Management

  Scenario: Add a valid product to the cart
    Given the customer is logged in
    And a product with ID "P20230423082243" exists
    When the customer adds 1 unit of "P20230423082243" to their cart
    Then the customer should be redirected to the "cartDetails" page
    And the customer’s "cart" should contain 1 unit(s) of "P20230423082243"

  Scenario: Attempt to add a product quantity greater than available stock
    Given the customer is logged in
    And a product with ID "P20230423084144" exists
    And the "P20230423084144" with ID "P20230423084144" has "pquantity" of 1
    When the customer adds 2 units of "P20230423084144" to their cart
    Then the system should display the message "Insufficient stock available"

  Scenario: Attempt to add zero quantity of a product
    Given the customer is logged in
    And a product with ID "P20230423082243" exists
    When the customer adds 0 units of "P20230423082243" to their cart
    Then the system should display the message "Quantity must be greater than zero"