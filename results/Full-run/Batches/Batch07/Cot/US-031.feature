# Thought Process
# The impacted database tables from the schema are:
# 1) orders: Columns impacted are orderid, shipped.
# 2) transactions: Columns impacted are transid, username, amount.
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) For shipping an order, the admin must ensure the order is pending (shipped = 0).
# 2) If the order is already shipped (shipped = 1), an error message should be displayed.
# 3) If the order ID is invalid, an error message indicating "order not found" should be shown.
# 
# The scenarios derived from this analysis are:
# 1) Happy Path: Admin ships a pending order successfully.
# 2) Negative Path: Admin attempts to ship an already shipped order and receives an error.
# 3) Boundary Case: Admin attempts to ship an order with an invalid ID and receives an error.

Feature: Order Shipping
  As an admin
  I want to ship pending orders
  So that customers receive their purchases

  Background:
    Given there are pending orders

  Scenario: Admin ships a pending order
    When the admin clicks 'Ship' for order with ID "TR10001"
    Then the order with ID "TR10001" should have status "shipped"
    Then the admin should be redirected to the "orderDetails" page

  Scenario: Admin attempts to ship an already shipped order
    Given a "order" with ID "TR10001" exists
    And the "order" with ID "TR10001" has "shipped" of 1
    When the admin clicks 'Ship' for order with ID "TR10001"
    Then the system should display the message "Order is already processed"
    Then the admin should be redirected to the "orderDetails" page

  Scenario: Admin attempts to ship an order with an invalid ID
    Given the "order" with ID "INVALID_ORDER_ID" does not exist
    When the admin clicks 'Ship' for order with ID "INVALID_ORDER_ID"
    Then the system should display the message "Order not found"
    Then the admin should be redirected to the "orderDetails" page