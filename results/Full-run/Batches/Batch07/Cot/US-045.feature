# Thought Process
# The impacted database tables from the schema are:
# 1) orders: Columns impacted are orderid, shipped.
# 2) transactions: Columns impacted are transid, amount.
# 3) product: Columns impacted are pid, pquantity.
# 4) user: Columns impacted are email, name.
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) For shipping an order, the system checks if the order exists (orderid).
# 2) If the order does not exist, the user is shown an error message.
# 3) If the order exists but is already marked as shipped, the user is shown a warning message.
# 4) If the order exists and is not shipped, the order's shipping status is updated successfully.
# 
# The scenarios derived from this analysis are:
# 1) Happy Path: Marking an order as shipped successfully updates the shipping status.
# 2) Negative Path: Attempting to ship a non-existent order results in an error message.
# 3) Boundary Case: Attempting to ship an already shipped order results in a warning message.

Feature: Order Shipping
  As an admin
  I want to ship orders
  So that they can be delivered to customers promptly

  Background:
    Given the admin is logged in
    And a "order" with ID "TR10001" exists
    And the "order" with ID "TR10001" has "shipped" of 0

  Scenario: Successfully mark an order as shipped
    When the admin marks the order with ID "TR10001" as shipped
    Then the "order" with ID "TR10001" should have "shipped" of 1
    Then the system should display the message "Order shipped successfully"
  
  Scenario: Attempt to ship an order that does not exist
    Given the "order" with ID "TR99999" does not exist
    When the admin marks the order with ID "TR99999" as shipped
    Then the system should display the message "Order does not exist"
  
  Scenario: Attempt to ship an already shipped order
    Given the "order" with ID "TR10001" has "shipped" of 1
    When the admin marks the order with ID "TR10001" as shipped
    Then the system should display the message "Order has already been shipped"