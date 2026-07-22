Feature: Update Shipping Status of Orders

  Background:
    Given the admin is logged in
    Given a "order" with ID "TR10001" exists

  Scenario: Successfully update the shipping status of an order
    When the admin updates the "order" with ID "TR10001" to "shipped"
    Then the "order" with ID "TR10001" should have status "shipped"
    Then the system should display the message "Shipping status updated successfully."

  Scenario: Attempt to update a non-existent order ID
    Given a "order" with ID "TR99999" does not exist
    When the admin updates the "order" with ID "TR99999" to "shipped"
    Then the system should display the message "Order does not exist."

  Scenario: Attempt to update the shipping status of an already shipped order
    When the admin updates the "order" with ID "TR10001" to "shipped"
    When the admin updates the "order" with ID "TR10001" to "shipped"
    Then the system should display the message "Shipping status cannot be modified."