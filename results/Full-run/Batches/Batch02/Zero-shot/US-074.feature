Feature: Product Viewing

  Scenario: Guest views available products
    Given products are available
    When the guest browses or searches
    Then the products are displayed

  Scenario: Guest searches for a non-existent product
    Given the guest searches for a product that does not exist
    When the search is processed
    Then a no results message displays

  Scenario: Guest applies a filter with no matching results
    Given a filter applied that results in no products
    When viewing filters
    Then the system should indicate no products match the criteria