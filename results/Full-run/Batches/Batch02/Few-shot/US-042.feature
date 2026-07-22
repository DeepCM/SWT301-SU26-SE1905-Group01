Feature: Product Search

  Scenario: Successful product search with valid keyword
    Given the customer is logged in
    When the customer searches for products with the keyword "iPhone"
    Then the customer should be redirected to the "productList" page
    And the system should display the message "Showing results for 'iPhone'"
  
  Scenario: No products match the search term
    Given the customer is logged in
    When the customer searches for products with the keyword "nonexistentproduct"
    Then the customer should be redirected to the "productList" page
    And the system should display the message "No products match your search."

  Scenario: Search term is empty
    Given the customer is logged in
    When the customer searches for products with an empty string
    Then the customer should be redirected to the "productList" page
    And the system should display the message "Please enter a search term."