Feature: Order Shipping

  Scenario: Happy Path - Admin ships a valid order
    Given the admin is logged in
    Given the "orders" with ID "TR10001" has "shipped" of 0
    When the admin ships the order
    Then the transaction for "orders" with ID "TR10001" should be "shipped"
    Then the user should be notified

  Scenario: Negative Path - Admin tries to ship an already shipped order
    Given the admin is logged in
    Given the "orders" with ID "TR10001" has "shipped" of 1
    When the admin tries to ship it again
    Then the system should display the message "Order has already been shipped."

  Scenario: Boundary Case - Admin tries to ship orders while logged out
    Given the admin is not logged in
    When attempted to ship orders
    Then the admin should be redirected to the "login" page