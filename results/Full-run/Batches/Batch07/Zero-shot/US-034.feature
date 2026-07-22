Feature: Reorder Past Items

  Scenario: Happy Path
    Given the customer is logged in
    Given the customer has a past order
    When the customer clicks 'Reorder'
    Then the customer should be redirected to the "cartDetails.jsp" page
    Then the customer's "cart" should contain 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"

  Scenario: Negative Path
    Given the customer is logged in
    Given the customer has an order history but no items
    When the customer tries to reorder
    Then the system should display the message "No items to reorder"

  Scenario: Boundary Case
    Given the customer is logged in
    Given the customer tries to reorder items from a canceled order
    When the customer tries to reorder
    Then the system should display the message "The order cannot be processed"