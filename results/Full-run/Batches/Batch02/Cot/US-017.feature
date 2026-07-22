# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - The user must be logged in to search for products.
#    - If the search input is empty, a prompt should remind the user to fill out the search field.
#    - If the search term does not match any products, an error message should indicate that no results were found.

Feature: Product Search Functionality

  Background:
    Given the customer is logged in

  Scenario: Successful product search by valid name
    Given the customer enters a valid search term "APPLE iPhone 13 Pro"
    When they execute the search
    Then the relevant products should be displayed

  Scenario: No search results found
    Given the customer enters a search term "NonExistentProduct"
    When they execute the search
    Then the system should display the message "No results found"

  Scenario: Search input is empty
    Given the customer submits an empty search
    When they attempt to look for results
    Then the system should display the message "Please fill out the search field"