Feature: Cart Management

  Scenario: Add product to cart successfully
    Given the customer is logged in
    Given a "product" with ID "P20230423082243" exists
    Given the "product" with ID "P20230423082243" has "pquantity" of 1000
    When the customer adds 1 unit(s) of "product" to their "cart"
    Then the customer should be redirected to the "cartDetails" page
    Then the customer’s "cart" should contain 1 unit(s) of "product"

  Scenario: Attempt to add product with insufficient stock
    Given the customer is logged in
    Given a "product" with ID "P20230423084144" exists
    Given the "product" with ID "P20230423084144" has "pquantity" of 0
    When the customer adds 1 unit(s) of "product" to their "cart"
    Then the system should display the message "Not enough stock available"

  Scenario: Attempt to add more items than are available
    Given the customer is logged in
    Given a "product" with ID "P20230423084144" exists
    Given the "product" with ID "P20230423084144" has "pquantity" of 1
    When the customer adds 2 unit(s) of "product" to their "cart"
    Then the system should display the message "Stock limitation: only 1 item available"