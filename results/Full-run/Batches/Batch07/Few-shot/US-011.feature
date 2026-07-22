Feature: Order Status Retrieval

  Scenario: View order statuses successfully
    Given the customer is logged in
    And the customer has legitimate orders
    When the customer requests to view order statuses
    Then the customer should see the current status of each order
    And the system should display the message "Order statuses retrieved successfully"
  
  Scenario: No orders to view
    Given the customer is logged in
    And the customer has no orders to view
    When the customer accesses order history
    Then the customer should see the message "No orders found"

  Scenario: Server error while retrieving order statuses
    Given the customer is logged in
    And the customer has legitimate orders
    When a server error occurs while retrieving order statuses
    Then the customer should see the message "Error retrieving order statuses, please try again later"