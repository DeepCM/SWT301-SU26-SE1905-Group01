Feature: Order History Access for Admin

  Scenario: Accessing order history with available orders
    Given the admin is logged in
    When the admin accesses the order history
    Then all customers' orders should show with their details
    Then the admin should be redirected to the "orderDetails" page

  Scenario: Accessing order history with no orders available
    Given the admin is logged in
    And there are zero orders in the system
    When the admin accesses the order history
    Then the system should display the message "No orders available"

  Scenario: Accessing order history with a database connection error
    Given the admin is logged in
    When a database connection error occurs
    And the admin accesses the order history
    Then the system should display the message "Database connection error"