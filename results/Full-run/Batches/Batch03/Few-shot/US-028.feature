Feature: Inventory Management

  Scenario: View inventory levels as an admin
    Given the admin is logged in
    Given I am on the inventory management page
    When I view the list of products
    Then I should see details of each product's stock levels

  Scenario: Highlight product for restocking when stock is underflowed
    Given the admin is logged in
    Given I am on the inventory management page
    When I find a product's stock underflowed
    Then I should see the product highlighted for restocking

  Scenario: Error message when reducing stock below available quantity
    Given the admin is logged in
    Given I am on the inventory management page
    Given a "product" with ID "P20230423084144" exists
    Given the "product" with ID "P20230423084144" has "pquantity" of 1
    When the admin updates the "pquantity" of "product" with ID "P20230423084144" to 0
    Then the system should display the message "Stock cannot be reduced below zero."