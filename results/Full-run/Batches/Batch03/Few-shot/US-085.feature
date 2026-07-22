Feature: Inventory Management

  Scenario: View product inventory as an admin
    Given the admin is logged in
    When the admin views product inventory
    Then the inventory levels for products are displayed accurately

  Scenario: Handle error while fetching product details
    Given the admin is logged in
    Given an internal error occurs while fetching product details
    When the admin views inventory
    Then the system should display the message "Error retrieving product details"

  Scenario: Display low stock alerts
    Given the admin is logged in
    Given an admin views inventory with products at low stock
    When the inventory levels are displayed
    Then alerts for low stock are shown