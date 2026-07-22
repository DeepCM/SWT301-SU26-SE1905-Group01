Feature: Product Search Functionality

  Scenario: Successful product search by name or type
    Given the customer is logged in
    When the customer enters a valid search term
    And the customer executes the search
    Then the relevant products should be displayed
    And the customer should be redirected to the "searchResults" page

  Scenario: No search results found
    Given the customer is logged in
    When the customer enters a search term that does not match any products
    And the customer executes the search
    Then the system should display the message "No results found"
    And the customer should be redirected to the "searchResults" page

  Scenario: Empty search input
    Given the customer is logged in
    When the customer submits an empty search
    And the customer attempts to look for results
    Then the system should display the message "Please fill out the search field"
    And the customer should be redirected to the "searchResults" page