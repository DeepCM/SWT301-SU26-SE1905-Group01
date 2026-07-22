Feature: Inventory Management

  Scenario: Admin views inventory levels
    Given the admin is logged in
    Given the product with ID "P20230423082243" exists
    When the admin navigates to the inventory page
    Then the inventory levels are displayed

  Scenario: Admin tries to access inventory without being logged in
    Given the admin is not logged in
    When the admin navigates to the inventory page
    Then the admin should be redirected to the "login" page

  Scenario: Admin views inventory details for a non-existent product
    Given the product with ID "P999999999" does not exist
    When the admin searches for the product with ID "P999999999"
    Then the system should display the message "Product not found"