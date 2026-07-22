Feature: Inventory Management

  Scenario: View inventory levels as an admin
    Given the admin is logged in
    Given I am on the inventory management page
    When the admin views the list of products
    Then I should see details of each product's stock levels

  Scenario: No products listed in inventory
    Given the admin is logged in
    Given I am on the inventory management page
    When the admin views the list of products
    Then the system should display the message "No products available"

  Scenario: Highlight product for restocking due to stock underflow
    Given the admin is logged in
    Given I am on the inventory management page
    When I find a product's stock underflowed
    Then I should see the product highlighted for restocking

  Scenario: Reduce stock below available quantity
    Given the admin is logged in
    Given I am on the inventory management page
    When I try to reduce stock below what is available
    When I press submit
    Then I should see an error message "Cannot reduce stock below zero"