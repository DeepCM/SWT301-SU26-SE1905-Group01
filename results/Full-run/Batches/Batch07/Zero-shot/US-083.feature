Feature: Order History

  Scenario: View order history with prior orders
    Given the customer is logged in
    And a "orders" with ID "TR10001" exists
    When the customer navigates to orderDetails.jsp
    Then the customer should be redirected to the "orderDetails.jsp" page
    And the customer should see a list of their past orders.

  Scenario: View order history with no prior orders
    Given the customer is logged in
    And a "orders" with ID "TR10001" does not exist
    When the customer navigates to orderDetails.jsp
    Then the customer should be redirected to the "orderDetails.jsp" page
    And the system should display the message "No orders exist."

  Scenario: Attempt to view more orders than available
    Given the customer is logged in
    And a "orders" with ID "TR10001" exists
    When the customer attempts to view more orders than available
    Then the customer should be redirected to the "orderDetails.jsp" page
    And the customer should see only the available number of orders displayed.