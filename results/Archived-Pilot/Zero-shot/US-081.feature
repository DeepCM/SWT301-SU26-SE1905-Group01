Feature: Cart Management

  Scenario: Happy Path
    Given a user logged into their account
    When they add a product to the cart
    Then the product is successfully added to the cart
    And the database reflects the updated cart with the added product

  Scenario: Negative Path
    Given a user tries to add a product with insufficient stock
    When they attempt to add it
    Then an error message is displayed
    And the database remains unchanged

  Scenario: Boundary Case
    Given a user tries to add a product with zero quantity
    When they attempt to add it
    Then an appropriate error message is displayed
    And the database remains unchanged