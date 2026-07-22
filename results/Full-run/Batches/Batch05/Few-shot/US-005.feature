Feature: Cart Management

  Scenario: Happy Path - Adding a product to the cart
    Given the customer is logged in
    Given a "product" with ID "P20230423082243" exists
    When the customer adds 1 unit of "product" to their "cart"
    Then the customer should be redirected to the "cartDetails" page
    Then the customer’s "cart" should contain 1 unit(s) of "product"

  Scenario: Negative Path - Adding a product that is out of stock
    Given the customer is logged in
    Given a "product" with ID "P20230423084144" has "quantity" of 0
    When the customer adds 1 unit of "product" to their "cart"
    Then the system should display the message "The product is unavailable."

  Scenario: Boundary Case - Adding a negative quantity
    Given the customer is logged in
    Given a "product" with ID "P20230423082243" exists
    When the customer adds -1 unit of "product" to their "cart"
    Then the system should display the message "Quantity must be a positive integer."