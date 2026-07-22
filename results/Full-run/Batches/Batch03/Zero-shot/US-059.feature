Feature: Inventory Management

  Scenario: View current stock levels
    Given the admin is logged in
    When the admin is viewing my inventory
    Then I should see a list of products with their stock levels

  Scenario: Attempt to view a non-existent product
    Given the admin is logged in
    Given a "product" with ID "non-existent" does not exist
    When the admin attempts to view the details of the product
    Then I should see an error message

  Scenario: View stock levels when inventory is empty
    Given the admin is logged in
    Given the "product" with ID "empty" does not exist
    When the admin views stock levels
    Then I should be informed that there are no products in stock