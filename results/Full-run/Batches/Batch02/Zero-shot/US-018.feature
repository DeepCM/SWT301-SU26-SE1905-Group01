Feature: Customer Order Search Management

  Scenario: Admin searches for customer orders successfully
    Given the admin is logged in
    When the admin inputs a customer name or order ID
    And they search
    Then the relevant orders should be displayed

  Scenario: Admin searches for customer orders with no matches
    Given the admin is logged in
    When the admin inputs a search query that does not return any orders
    And they search
    Then the system should display the message "No orders found matching your search."

  Scenario: Admin attempts to search orders without proper permissions
    Given the admin is logged in
    When the admin attempts to search orders without proper permissions
    Then the system should display the message "Access denied to view certain orders."