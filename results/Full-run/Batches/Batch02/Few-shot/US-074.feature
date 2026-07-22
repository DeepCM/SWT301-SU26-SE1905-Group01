Feature: Product Viewing

  Scenario: Guest views available products
    Given products are available
    When the guest browses or searches
    Then the products are displayed

  Scenario: Guest searches for a non-existent product
    Given the guest is not logged in
    When the guest searches for a product that does not exist
    Then the system should display the message "No results found"

  Scenario: Guest applies a filter with no matching results
    Given the guest is not logged in
    When the guest applies a filter that results in no products
    Then the system should indicate "No products match the criteria"