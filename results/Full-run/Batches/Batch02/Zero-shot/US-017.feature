Feature: Product Search

  Scenario: Happy Path - Valid search term
    Given the customer is logged in
    When the customer enters a valid search term
    And they execute the search
    Then the relevant products should be displayed

  Scenario: Negative Path - No matching products
    Given the customer is logged in
    When the customer enters a search term that does not match any products
    Then the system should display the message "No results found"

  Scenario: Boundary Case - Empty search input
    Given the customer is logged in
    When the customer submits an empty search
    Then the system should display the message "Please fill out the search field"