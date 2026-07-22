Feature: Update Shipping Status of Orders

  Scenario: Happy Path - Update shipping status of a valid order
    Given the admin is logged in
    Given a "order" with ID "TR10001" exists
    When the admin updates the "order" with ID "TR10001" to "shipped"
    Then the "order" with ID "TR10001" should have status "shipped"
    Then the system should display the message "Shipping status updated successfully."

  Scenario: Negative Path - Attempt to update a non-existent order
    Given the admin is logged in
    Given a "order" with ID "INVALID_ORDER_ID" does not exist
    When the admin updates the "order" with ID "INVALID_ORDER_ID" to "shipped"
    Then the system should display the message "The order does not exist."

  Scenario: Boundary Case - Attempt to update an already shipped order
    Given the admin is logged in
    Given a "order" with ID "TR10001" exists
    Given the "order" with ID "TR10001" has status "shipped"
    When the admin updates the "order" with ID "TR10001" to "shipped"
    Then the system should display the message "The status cannot be modified."