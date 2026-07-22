Feature: Admin Inventory Management

  Scenario: Admin reviews inventory levels
    Given the admin is logged in
    When the admin accesses the inventory section
    Then the admin should be redirected to the "adminStock" page
    And the admin's "inventory" should contain 0 unit(s) of "product" if there are no products listed
    And the admin's "inventory" should contain products and their quantities if available

  Scenario: Accessing inventory without admin privileges
    Given the admin is not logged in
    When the admin accesses the inventory section
    Then the system should display the message "Insufficient privileges"
    And the admin should be redirected to the "login" page

  Scenario: No products in inventory
    Given the admin is logged in
    When the admin accesses the inventory section
    Then the system should display the message "The inventory is currently empty"