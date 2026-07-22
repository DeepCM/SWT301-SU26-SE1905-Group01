Feature: Reorder Past Items

  Scenario: Happy Path - Reordering items from past order
    Given the customer is logged in
    And the customer has a past order
    When the customer clicks 'Reorder'
    Then the customer should be redirected to the "cartDetails" page
    And the customer's "cart" should contain 1 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)"
  
  Scenario: Negative Path - Attempting to reorder with no items in order history
    Given the customer is logged in
    And the customer has an order history but no items
    When the customer tries to reorder
    Then the system should display the message "No items to reorder"

  Scenario: Boundary Case - Attempting to reorder items from a canceled order
    Given the customer is logged in
    And the customer has a past order that has been canceled
    When the customer tries to reorder items from the canceled order
    Then the system should display the message "The order cannot be processed"