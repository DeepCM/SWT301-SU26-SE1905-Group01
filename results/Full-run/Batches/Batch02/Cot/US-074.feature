# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - The user can browse or search for products on the product management module.
#    - If the user searches for a product that does not exist, a no results message should be displayed.
#    - If a filter is applied that results in no products, the system should indicate that no products match the criteria.

Feature: Product Viewing

  Scenario: Guest views available products
    Given products are available
    When the guest browses or searches
    Then the products are displayed

  Scenario: Guest searches for a non-existent product
    Given products are available
    When the guest searches for a non-existent product
    Then a no results message displays

  Scenario: Guest applies a filter with no matching results
    Given products are available
    When the guest applies a filter that results in no products
    Then the system should indicate no products match the criteria