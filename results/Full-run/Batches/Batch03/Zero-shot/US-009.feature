Feature: Inventory Management

  Scenario: View inventory levels successfully
    Given the admin is logged in
    When the admin navigates to the adminStock page
    Then all products should show their stock levels

  Scenario: Inventory data cannot be retrieved
    Given the admin is logged in
    When the admin navigates to the adminStock page
    Then the system should display the message "Error: Inventory data cannot be retrieved"

  Scenario: All products are out of stock
    Given the admin is logged in
    Given the admin navigates to the adminStock page
    Then the system should display the message "No products are available"