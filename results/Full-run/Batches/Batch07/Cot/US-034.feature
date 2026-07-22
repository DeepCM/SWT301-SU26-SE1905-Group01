# Thought Process
# The impacted database tables for the user story are:
# 1) orders: orderid, prodid, quantity, amount, shipped
# 2) usercart: username, prodid, quantity
# The conditional business logic identified in the UI Architecture Map includes:
# - If the user has items in their order history, they can reorder.
# - If the user has no items in their order history, a message stating "No items to reorder" should be displayed.
# - If the user attempts to reorder items from a canceled order, a notification should indicate that the order cannot be processed.
# The scenarios derived from this analysis are as follows:
# 1) Happy Path: User has a past order and successfully reorders items.
# 2) Negative Path: User has an order history but no items to reorder.
# 3) Boundary Case: User attempts to reorder items from a canceled order.

Feature: Reorder Past Items
  As a registered user
  I want to re-order past items
  So that I can quickly buy frequently purchased items

  Background:
    Given the customer is logged in
    And the customer has a past order

  Scenario: Successfully reorder items from past order
    When the customer clicks 'Reorder'
    Then the items should be added back to the customer's cart
    And the customer should be redirected to the "cartDetails" page

  Scenario: Attempt to reorder with no items in order history
    Given the customer has an order history but no items
    When the customer tries to reorder
    Then the system should display the message "No items to reorder"

  Scenario: Attempt to reorder items from a canceled order
    Given the customer tries to reorder items from a canceled order
    Then the system should display a notification that the order cannot be processed