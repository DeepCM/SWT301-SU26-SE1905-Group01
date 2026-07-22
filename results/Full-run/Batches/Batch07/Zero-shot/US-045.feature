Feature: Order Shipping

  Scenario: Mark an order as shipped successfully
    Given an admin is logged in
    Given an "order" with ID "TR10001" exists
    When the admin marks the "order" with ID "TR10001" as "shipped"
    Then the "order" with ID "TR10001" should have status "1"
    Then the admin should be redirected to the "orderDetails" page
    Then the system should display the message "Order shipped successfully."

  Scenario: Attempt to ship an order that does not exist
    Given an admin is logged in
    Given an "order" with ID "TR99999" does not exist
    When the admin marks the "order" with ID "TR99999" as "shipped"
    Then the system should display the message "Order does not exist."
    Then the admin should be redirected to the "orderDetails" page

  Scenario: Attempt to ship a product that has already been shipped
    Given an admin is logged in
    Given an "order" with ID "TR10001" exists
    Given the "order" with ID "TR10001" has "shipped" of 1
    When the admin marks the "order" with ID "TR10001" as "shipped"
    Then the system should display the message "Order has already been shipped."
    Then the admin should be redirected to the "orderDetails" page