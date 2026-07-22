# Thought Process
# The impacted database tables for the user story are:
# 1) Table: product
#    - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# - The user must be logged in to perform a search (conditional check).
# - If the search term is empty, the user should be prompted to enter a search term.
# - If the search term yields no results, the user should be informed that no products match the search.
# - If a valid search term is entered, a list of matching products should be displayed.

Feature: Product Search
  As a user
  I want to search for products using keywords
  So that I can find specific items easily

  Background:
    Given the user is logged in

  Scenario: Successful product search with valid term
    When I enter a valid search term "iPhone"
    Then I should see a list of matching products

  Scenario: No products match the search term
    When I enter a search term "NonExistentProduct"
    Then I should see the message "No products match your search."

  Scenario: Attempt to search with an empty string
    When I enter a search term ""
    Then I should see the message "Please enter a search term."