Feature: Order History

  Scenario: View order history successfully
    Given the customer is logged in
    When the customer requests their order history
    Then the customer should be redirected to the "orderDetails" page
    And the system should display the message "Here are your past orders."

  Scenario: No past orders
    Given the customer is logged in
    And the customer has no past orders
    When the customer requests their order history
    Then the customer should be redirected to the "orderDetails" page
    And the system should display the message "No orders found."

  Scenario: Database error while fetching order details
    Given the customer is logged in
    When a database error occurs while fetching the order details
    And the customer requests their order history
    Then the customer should be redirected to the "orderDetails" page
    And the system should display the message "Unable to retrieve order details at this time."