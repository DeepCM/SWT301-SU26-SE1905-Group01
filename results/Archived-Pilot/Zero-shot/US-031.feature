Feature: Shipping Management

  Scenario: Happy Path
    Given there are pending orders
    When I click 'Ship'
    Then the order status should update to shipped
    And the database should reflect the order status as 'shipped'

  Scenario: Negative Path
    Given I try to ship an already shipped order
    When I click 'Ship'
    Then I should see an error indicating the order is already processed
    And the HTTP response code should be 400

  Scenario: Boundary Case
    Given the admin attempts to ship an order with an invalid ID
    When I click 'Ship'
    Then I should see an order not found error
    And the HTTP response code should be 404