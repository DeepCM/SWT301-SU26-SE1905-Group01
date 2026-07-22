Feature: Inventory Management

  Scenario: View inventory levels as an admin
    Given the admin is logged in
    When the admin navigates to the adminStock page
    Then the inventory levels are displayed

  Scenario: Admin tries to access inventory without being logged in
    Given the admin is not logged in
    When the admin navigates to the adminStock page
    Then the admin should be redirected to the login page

  Scenario: Admin views inventory details for a non-existent product
    Given a "product" with ID "non_existent_product" does not exist
    When the admin searches for "non_existent_product"
    Then the system should display the message "Product not found"