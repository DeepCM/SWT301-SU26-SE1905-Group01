Feature: View Shipped Orders

  Scenario: View all shipped orders as an admin
    Given the admin is logged in
    Given I am on the shipped orders page
    When I request to view the list
    Then I should see all shipped orders

  Scenario: No shipped orders available
    Given the admin is logged in
    Given there are no shipped orders
    When I refresh the content
    Then the system should display the message "No shipped orders available."

  Scenario: No matching orders after applying filters
    Given the admin is logged in
    Given I am on the shipped orders page
    Given I apply filters and there are no matching orders
    Then the system should display the message "No shipped orders available."