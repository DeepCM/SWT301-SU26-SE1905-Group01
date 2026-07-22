Feature: Admin Inventory Management

  Scenario: Admin reviews inventory levels
    Given the admin is logged in
    When the admin accesses the inventory section
    Then the admin should be redirected to the "adminStock" page
    And the system should display the message "List of all products and their quantities"

  Scenario: Accessing inventory without admin privileges
    Given the admin is not logged in
    When the admin accesses the inventory section
    Then the admin should be redirected to the "login" page
    And the system should display the message "Insufficient privileges"

  Scenario: No products in inventory
    Given the admin is logged in
    And there are no products listed in inventory
    When the admin accesses the inventory section
    Then the admin should be redirected to the "adminStock" page
    And the system should display the message "The inventory is currently empty"