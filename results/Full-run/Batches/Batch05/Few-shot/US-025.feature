Feature: Cart Management

  Scenario: Add product to cart successfully
    Given a "product" with ID "P20230423082243" exists
    Given the customer is logged in
    Given the customer's "cart" is empty
    When the customer adds 1 unit of "product" to their "cart"
    Then the customer's "cart" should contain 1 unit(s) of "product"
    Then the customer should be redirected to the "userHome" page

  Scenario: Attempt to add out-of-stock product
    Given a "product" with ID "P20230423084144" exists
    Given the customer is logged in
    When the customer adds 1 unit of "product" to their "cart"
    Then the system should display the message "Product is out of stock"

  Scenario: Attempt to add quantity exceeding cart limit
    Given a "product" with ID "P20230423082243" exists
    Given the customer is logged in
    Given the customer's "cart" contains 10 unit(s) of "product"
    When the customer adds 1 unit of "product" to their "cart"
    Then the system should display the message "Cart limit exceeded"