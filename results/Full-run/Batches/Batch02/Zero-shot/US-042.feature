Feature: Product Search

  Scenario: Successful product search
    Given the customer is logged in
    When the customer enters a valid search term
    Then the customer should be redirected to the "adminViewProduct" page
    And the system should display the message "List of matching products"

  Scenario: No products match the search term
    Given the customer is logged in
    When the customer enters a search term that yields no results
    Then the customer should be redirected to the "adminViewProduct" page
    And the system should display the message "No products match your search"

  Scenario: Empty search term
    Given the customer is logged in
    When the customer attempts to search with an empty string
    Then the customer should be redirected to the "adminViewProduct" page
    And the system should display the message "Please enter a search term"