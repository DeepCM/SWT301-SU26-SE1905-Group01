Feature: Order History

  Scenario: View order history with previous orders
    Given the customer is logged in
    And the customer has previous orders
    When the customer navigates to order history
    Then the customer should see a list of their past orders

  Scenario: View order history with no previous orders
    Given the customer is logged in
    And the customer has no previous orders
    When the customer checks their order history
    Then the customer should be informed that they have not placed any orders

  Scenario: View order history during network disruption
    Given the customer is logged in
    And there is a network disruption
    When the customer tries to access their order history
    Then the customer should see an error message indicating the inability to fetch data