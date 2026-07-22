Feature: Inventory Management

  Scenario: View current stock levels as an admin
    Given the admin is logged in
    When the admin views the inventory
    Then the admin should see a list of products with their stock levels

  Scenario: Attempt to view a non-existent product
    Given the admin is logged in
    When the admin attempts to view a non-existent product
    Then the system should display the message "Product not found"

  Scenario: View stock levels when inventory is empty
    Given the admin is logged in
    And a "product" with ID "nonexistent" does not exist
    When the admin views the inventory
    Then the system should display the message "There are no products in stock"