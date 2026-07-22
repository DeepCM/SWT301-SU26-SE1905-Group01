Feature: Cart Management

  Scenario: Happy Path
    Given a user logged into their account
    When they add a product to the cart
    Then the product is successfully added to the cart
    And the database reflects the product quantity in the cart

  Scenario: Negative Path
    Given a user logged into their account
    And the product has insufficient stock
    When they attempt to add the product to the cart
    Then an error message is displayed
    And the database remains unchanged

  Scenario: Boundary Case
    Given a user logged into their account
    When they attempt to add a product with zero quantity
    Then an appropriate error message is displayed
    And the database remains unchanged