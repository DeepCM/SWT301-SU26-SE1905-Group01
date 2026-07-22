Feature: Admin Dashboard Inventory Review

  Background: 
    Given the admin is logged in to the admin dashboard

  Scenario: Happy Path - Review Inventory Levels
    When I access the inventory section
    Then I should see a list of all products and their quantities
    And the HTTP response code should be 200

  Scenario: Negative Path - Access Without Admin Privileges
    Given the user is not logged in as an admin
    When I access the inventory section
    Then I should receive an error message about insufficient privileges
    And the HTTP response code should be 403

  Scenario: Boundary Case - No Products in Inventory
    When I access the inventory section
    And there are no products in inventory
    Then I should see a message indicating that the inventory is currently empty
    And the HTTP response code should be 200