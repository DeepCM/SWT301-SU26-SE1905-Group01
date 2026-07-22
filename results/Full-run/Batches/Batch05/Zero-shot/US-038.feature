Feature: Cart Management

  Scenario: Add product to cart successfully
    Given a "product" with ID "P20230423082243" exists
    Given the customer is logged in
    When the customer adds 1 unit(s) of "P20230423082243" to their "cart"
    Then the customer’s "cart" should contain 1 unit(s) of "P20230423082243"
    Then the system should display the message "Product added to cart successfully."

  Scenario: Add product to cart with insufficient stock
    Given a "product" with ID "P20230423084144" exists
    Given the customer is logged in
    When the customer adds 5 unit(s) of "P20230423084144" to their "cart"
    Then the system should display the message "Insufficient stock available."

  Scenario: Add zero quantity of a product to cart
    Given a "product" with ID "P20230423082243" exists
    Given the customer is logged in
    When the customer adds 0 unit(s) of "P20230423082243" to their "cart"
    Then the system should display the message "Quantity must be greater than zero."