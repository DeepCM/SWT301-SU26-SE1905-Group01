Feature: Order Shipping

  Scenario: Happy Path - Admin ships a valid order
    Given the admin is logged in
    Given the order with ID "TR10001" exists
    Given the order with ID "TR10001" has "shipped" of 0
    When the admin ships the order with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "shipped"
    Then the user should be redirected to the "shippedItems" page
    Then the system should display the message "Order has been successfully shipped."

  Scenario: Negative Path - Admin tries to ship an already shipped order
    Given the admin is logged in
    Given the order with ID "TR10001" exists
    Given the order with ID "TR10001" has "shipped" of 1
    When the admin tries to ship the order with ID "TR10001"
    Then the system should display the message "Error: Order has already been shipped."

  Scenario: Boundary Case - Admin is logged out and tries to ship orders
    Given the admin is not logged in
    When the admin tries to ship the order with ID "TR10001"
    Then the admin should be redirected to the "login" page