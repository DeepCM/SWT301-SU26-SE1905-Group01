Feature: Demand Notification for Out-of-Stock Products

  Scenario: Happy Path
    Given an out-of-stock product
    When I express my demand
    Then I should receive confirmation that I will be notified upon restock
    And the database should record my demand for the product

  Scenario: Negative Path
    Given I already expressed my demand for the product
    When I try to express my demand again
    Then I should see an error indicating demand already exists
    And the database should not create a duplicate demand entry

  Scenario: Boundary Case
    Given an invalid product ID
    When I express my demand
    Then I should be notified of the invalid entry
    And the database should not record any demand for the invalid product ID