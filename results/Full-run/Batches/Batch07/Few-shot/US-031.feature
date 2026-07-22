Feature: Order Shipping

  Scenario: Ship pending orders
    Given there are pending orders
    When the admin clicks 'Ship'
    Then the order status should update to shipped
    Then the admin should be redirected to the "orderDetails" page
    Then the system should display the message "Order has been successfully shipped"

  Scenario: Attempt to ship already shipped order
    Given there is an order with ID "TR10001" that has been shipped
    When the admin clicks 'Ship' for order ID "TR10001"
    Then the system should display the message "Order is already processed"
    Then the admin should be redirected to the "orderDetails" page

  Scenario: Attempt to ship an order with an invalid ID
    Given the admin attempts to ship an order with ID "INVALID_ID"
    When the admin clicks 'Ship' for order ID "INVALID_ID"
    Then the system should display the message "Order not found"
    Then the admin should be redirected to the "orderDetails" page