Feature: View Orders Overview

  Scenario: Admin views all current orders
    Given the admin is logged in
    Given there are orders
    When the admin views the orders overview
    Then the admin should be redirected to the "orderDetails" page
    Then the system should display the message "List of all current orders"

  Scenario: Admin views orders when no orders are placed
    Given the admin is logged in
    Given no orders are placed
    When the admin views the orders overview
    Then the admin should be redirected to the "orderDetails" page
    Then the system should display the message "No orders available"

  Scenario: Admin attempts to retrieve orders with a database issue
    Given the admin is logged in
    Given a database issue
    When the admin attempts to retrieve orders
    Then the system should display the message "Error: Unable to access orders"