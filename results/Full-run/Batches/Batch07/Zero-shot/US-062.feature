Feature: View Orders

  Scenario: View all current orders
    Given the admin is logged in
    Given there are orders
    When the admin views the orders overview
    Then I should see a list of all current orders

  Scenario: No orders available
    Given the admin is logged in
    Given no orders are placed
    When the admin views the orders overview
    Then I should see a message stating there are no orders available

  Scenario: Database access issue
    Given the admin is logged in
    Given a database issue
    When the admin attempts to retrieve orders
    Then I should see an error notification indicating an access issue