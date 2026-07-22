Feature: Order Shipping

  Scenario: Ship pending orders
    Given there are pending orders
    When the admin clicks 'Ship'
    Then the order status should update to shipped

  Scenario: Attempt to ship already shipped order
    Given there are pending orders
    And the admin tries to ship an already shipped order
    Then the system should display the message "Order is already processed"

  Scenario: Attempt to ship an invalid order ID
    Given the admin attempts to ship an order with an invalid ID
    Then the system should display the message "Order not found"