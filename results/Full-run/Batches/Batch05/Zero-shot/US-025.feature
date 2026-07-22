Feature: Cart Management

  Scenario: Add product to cart successfully
    Given the customer is logged in
    Given a "product" with ID "P20230423082243" exists
    When the customer adds 1 unit of "product" to their "cart"
    Then the customer should be redirected to the "cartDetails.jsp" page
    Then the customer’s "cart" should contain 1 unit(s) of "product"

  Scenario: Attempt to add out-of-stock product
    Given the customer is logged in
    Given a "product" with ID "P20230423084144" exists
    When the customer adds 1 unit of "product" to their "cart"
    Then the system should display the message "Error: Product is out of stock."

  Scenario: Attempt to add quantity exceeding cart limit
    Given the customer is logged in
    Given a "product" with ID "P20230423082243" exists
    When the customer adds 1001 unit(s) of "product" to their "cart"
    Then the system should display the message "Error: Cart limit exceeded."