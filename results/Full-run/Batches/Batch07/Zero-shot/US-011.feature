Feature: Order Status Check

  Scenario: View order statuses successfully
    Given the customer is logged in
    And a "orders" with ID "TR10001" exists
    When the customer requests to view order statuses
    Then the customer should see the current status of each order

  Scenario: No orders to view
    Given the customer is logged in
    And a "orders" with ID "TR10001" does not exist
    When the customer accesses order history
    Then the system should display the message "No orders found"

  Scenario: Server error while retrieving order statuses
    Given the customer is logged in
    When a server error occurs while retrieving order statuses
    Then the system should display the message "Error retrieving order statuses"