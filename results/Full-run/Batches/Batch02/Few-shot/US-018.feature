Feature: Admin Order Search

  Scenario: Admin searches for customer orders successfully
    Given the admin is logged in
    When the admin inputs a customer name "guest@gmail.com" or order ID "TR10001"
    Then the relevant orders should be displayed

  Scenario: Admin searches for customer orders with no matches
    Given the admin is logged in
    When the admin inputs a customer name "nonexistent@gmail.com" or order ID "TR99999"
    Then the system should display the message "No orders found matching your search criteria."

  Scenario: Admin attempts to search orders without proper permissions
    Given the admin is logged in
    When the admin inputs a customer name "admin@gmail.com" or order ID "TR10001"
    Then the system should display the message "You do not have permission to access these orders."